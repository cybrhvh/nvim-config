#!/bin/bash

GH="https://github.com/"
GHAPI="https://api.github.com/repos/"
GHAPI2="/contents/colors"
OUT="$HOME/.config/nvim/themes/themes.txt"

if [[ ! $1 ]]; then
    read -p "Please provide a GitHub repository to download the colorscheme: " LINKIN
else
    LINKIN=$1
fi

if [[ "$LINKIN" == $GH* ]]; then
    REPO=${LINKIN#$GH}
    LINKOUT=$GHAPI$REPO$GHAPI2
else
    REPO=$LINKIN
    LINKOUT=$GHAPI$REPO$GHAPI2
fi

[[ $LINKIN != *"/"* ]] && echo "Not a valid repository" >&2 && exit 1

if grep -q "$REPO" $OUT; then echo "Colorscheme alredy exists!" >&2 && exit 1; fi

echo "Attempting to curl $LINKOUT..."

if json=$(curl -fsSL "$LINKOUT"); then
    echo -e "\n\n# $REPO\n" >> $OUT 
    jq -r '.[].name | select(test("\\.(lua|vim)$")) | sub("\\.(lua|vim)$"; "")' <<< "$json" | sort -u >> $OUT
else 
    echo "Failed!" >&2
    exit 1
fi

echo "Success! The colorscheme is now installed"
