#!/bin/bash
# Реальное воспроизведение лабораторной работы №15.
# Требуется учётная запись lab15 на localhost и настроенный SSH-ключ.
set -e

SRC="$HOME/Desktop/lab22"
WORK="$HOME/lab15"
REMOTE="lab15@localhost"

mkdir -p "$WORK/archives" "$WORK/extracted" "$WORK/mirror"
rm -f "$WORK/archives/lab22.tar" "$WORK/archives/lab22.tar.gz" \
      "$WORK/archives/lab22.tar.bz2" "$WORK/archives/lab22.tar.xz" \
      "$WORK/archives/lab22.zip"

echo "== Исходный проект =="
du -sh "$SRC"
du -sh --exclude=shots "$SRC"
find "$SRC" -path '*/shots' -prune -o -type f -print | wc -l

echo "== tar =="
tar -C "$HOME/Desktop" --exclude='lab22/shots' -cvf "$WORK/archives/lab22.tar" lab22 >/dev/null
ls -lh "$WORK/archives/lab22.tar"
tar -tf "$WORK/archives/lab22.tar" | head -5

echo "== gzip, bzip2, xz =="
tar -C "$HOME/Desktop" --exclude='lab22/shots' -czf "$WORK/archives/lab22.tar.gz" lab22
tar -C "$HOME/Desktop" --exclude='lab22/shots' -cjf "$WORK/archives/lab22.tar.bz2" lab22
tar -C "$HOME/Desktop" --exclude='lab22/shots' -cJf "$WORK/archives/lab22.tar.xz" lab22
ls -lh "$WORK"/archives/lab22.tar*
gzip -tv "$WORK/archives/lab22.tar.gz"
bzip2 -tv "$WORK/archives/lab22.tar.bz2"
xz -tv "$WORK/archives/lab22.tar.xz"

echo "== zip =="
(cd "$HOME/Desktop" && zip -qr "$WORK/archives/lab22.zip" lab22 -x 'lab22/shots/*')
ls -lh "$WORK/archives/lab22.zip"
unzip -l "$WORK/archives/lab22.zip" | tail -2

echo "== перенос по сети и распаковка =="
scp -q "$WORK/archives/lab22.tar" "$REMOTE:~/backup/"
ssh "$REMOTE" 'rm -rf ~/restored_tar && mkdir -p ~/restored_tar && tar -xf ~/backup/lab22.tar -C ~/restored_tar'
ssh "$REMOTE" 'du -sb ~/restored_tar/lab22; find ~/restored_tar/lab22 -type f | wc -l'

echo "== проверка SHA-256 =="
SRC_HASH=$(cd "$SRC" && find . -path ./shots -prune -o -type f -print0 |
           sort -z | xargs -0 sha256sum | sha256sum | cut -d' ' -f1)
DST_HASH=$(ssh "$REMOTE" 'cd ~/restored_tar/lab22 && find . -type f -print0 |
           sort -z | xargs -0 sha256sum | sha256sum' | cut -d' ' -f1)
echo "source: $SRC_HASH"
echo "remote: $DST_HASH"
test "$SRC_HASH" = "$DST_HASH"

echo "== rsync локально =="
rm -rf "$WORK/mirror/lab22"
rsync -a --delete --exclude=shots "$SRC/" "$WORK/mirror/lab22/"
rsync -av --delete --exclude=shots "$SRC/" "$WORK/mirror/lab22/"

echo "== rsync по сети =="
ssh "$REMOTE" 'mkdir -p ~/backup/mirror'
rsync -avz --delete --exclude=shots -e ssh "$SRC/" "$REMOTE:~/backup/mirror/lab22/" | tail -6
rsync -avz --delete --exclude=shots -e ssh "$SRC/" "$REMOTE:~/backup/mirror/lab22/"
ssh "$REMOTE" 'du -sh ~/backup/mirror/lab22; find ~/backup/mirror/lab22 -type f | wc -l'

echo "== Git =="
rm -rf "$WORK/gitwork" "$WORK/git"
cp -a "$SRC" "$WORK/gitwork"
rm -rf "$WORK/gitwork/shots"
(cd "$WORK/gitwork" && git init -q -b main &&
 git config user.name "Beablodd" &&
 git config user.email "beablodd@ubuntu" &&
 git add . && git commit -q -m "ЛР22: исходный код проекта")
git init -q --bare "$WORK/git/remote.git"
(cd "$WORK/gitwork" && git remote add origin "$WORK/git/remote.git" &&
 git push -q -u origin main && git log --oneline)
echo "/* ЛР15: проверка синхронизации */" >> "$WORK/gitwork/ex1/fork1.c"
(cd "$WORK/gitwork" && git add -A &&
 git commit -q -m "ЛР15: проверка синхронизации" && git push -q &&
 git log --oneline)
git --git-dir="$WORK/git/remote.git" log main --oneline

echo "== Итоговые размеры =="
ls -lh "$WORK/archives"
echo "Готово."
