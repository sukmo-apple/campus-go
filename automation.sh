#!/bin/bash

# Konfigurasi
BASE_BRANCH="main"
PREFIX="feature/AG2-"
REMOTE="origin"

# Pastikan working tree bersih
if [[ -n $(git status --porcelain) ]]; then
  echo "Working tree tidak bersih. Commit/stash dulu."
  exit 1
fi

# Ambil update terbaru
git checkout $BASE_BRANCH
git pull $REMOTE $BASE_BRANCH

# Loop branch AG2-1 sampai AG2-8
for i in {1..8}
do
  BRANCH="${PREFIX}${i}"
  FILE="AG2-${i}.txt"

  echo "=============================="
  echo "Membuat branch: $BRANCH"
  echo "=============================="

  # Buat branch baru
  git checkout -b "$BRANCH"

  # Buat file txt
  echo "Ini file untuk $BRANCH" > "$FILE"

  # Commit
  git add "$FILE"
  git commit -m "Add $FILE"

  # Push branch ke GitHub
  git push -u $REMOTE "$BRANCH"

  # Kembali ke main
  git checkout $BASE_BRANCH
done

echo "Selesai semua branch dibuat dan dipush."
