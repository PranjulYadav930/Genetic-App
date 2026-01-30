#!/bin/sh

# Replace commits authored/committed by OLD_EMAIL with CORRECT_NAME/CORRECT_EMAIL
OLD_EMAIL="112792111+MayankYadav013@users.noreply.github.com"
CORRECT_NAME="Pranjul Yadav"
CORRECT_EMAIL="pranjulyadav9302004@gmail.com"

git filter-branch --env-filter '
if [ "$GIT_COMMITTER_EMAIL" = "'$OLD_EMAIL'" ]
then
    export GIT_COMMITTER_NAME="'$CORRECT_NAME'"
    export GIT_COMMITTER_EMAIL="'$CORRECT_EMAIL'"
fi
if [ "$GIT_AUTHOR_EMAIL" = "'$OLD_EMAIL'" ]
then
    export GIT_AUTHOR_NAME="'$CORRECT_NAME'"
    export GIT_AUTHOR_EMAIL="'$CORRECT_EMAIL'"
fi
' --tag-name-filter cat -- --branches --tags
