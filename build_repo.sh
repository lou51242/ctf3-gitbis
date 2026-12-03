#!/bin/sh
set -eu

WORK=/tmp/repo-work
BARE="$REPO_BASE/secret.git"

rm -rf "$WORK" "$BARE"
mkdir -p "$REPO_BASE"

git init "$WORK"
cd "$WORK"

git config user.name "CTF"
git config user.email "ctf@example.invalid"

printf '%s\n' "Dépôt de démonstration" > README.md
git add README.md
git commit -m "Initialisation du dépôt"

printf '%s\n' "$FLAG" > note.txt
git add note.txt
git commit -m "Ajout d'une note"

git rm note.txt
git commit -m "Retrait de la note"

git clone --bare "$WORK" "$BARE"
