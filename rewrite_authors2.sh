#!/bin/sh

# Use a here-doc to pass the env-filter safely to git filter-branch
cd "$(dirname "$0")"

git filter-branch --env-filter "$(cat <<'FILTER'
if [ "$GIT_COMMITTER_EMAIL" = "112792111+MayankYadav013@users.noreply.github.com" ]
then
    export GIT_COMMITTER_NAME="Pranjul Yadav"
    export GIT_COMMITTER_EMAIL="pranjulyadav9302004@gmail.com"
fi
if [ "$GIT_AUTHOR_EMAIL" = "112792111+MayankYadav013@users.noreply.github.com" ]
then
    export GIT_AUTHOR_NAME="Pranjul Yadav"
    export GIT_AUTHOR_EMAIL="pranjulyadav9302004@gmail.com"
fi
FILTER
)" --tag-name-filter cat -- --branches --tags
