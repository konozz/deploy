#!/bin/bash
set -e

# 環境変数から共通鍵を取得
if [ -z "$DEPLOY_SECRET" ]; then
  echo "Error: DEPLOY_SECRET is not set!"
  exit 1
fi

# `deploy-files.txt` からファイルリストを取得し、復号化
while IFS= read -r file; do
  encrypted_file="$file.aes"
  if [[ -f "$encrypted_file" ]]; then
    echo "Decrypting $encrypted_file -> $file"
    openssl enc -aes-256-cbc -d -salt -pbkdf2 -in "$encrypted_file" -out "$file" -pass env:DEPLOY_SECRET
  else
    echo "Warning: Encrypted file $encrypted_file not found, skipping."
  fi
done < deploy-files.txt

echo "Decryption completed."
