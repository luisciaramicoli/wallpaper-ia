#!/usr/bin/env bash
# Instala o Wallpaper IA e baixa o Real-ESRGAN oficial (cerca de 45 MB).
set -euo pipefail
DIR="$(cd "$(dirname "$0")" && pwd)"
BIN="$HOME/.local/bin"
APPS="$HOME/.local/share/applications"
DADOS="$HOME/.local/share/wallpaper-ia"
URL="https://github.com/xinntao/Real-ESRGAN/releases/download/v0.2.5.0/realesrgan-ncnn-vulkan-20220424-ubuntu.zip"
SHA256="e5aa6eb131234b87c0c51f82b89390f5e3e642b7b70f2b9bbe95b6a285a40c96"
mkdir -p "$BIN" "$APPS" "$DADOS"

if [[ ! -x "$DADOS/realesrgan-ncnn-vulkan" ]]; then
  TMP="$(mktemp -d)"
  trap 'rm -rf "$TMP"' EXIT
  echo "Baixando o Real-ESRGAN…"
  curl -fL --progress-bar -o "$TMP/esrgan.zip" "$URL"
  echo "$SHA256  $TMP/esrgan.zip" | sha256sum --check --quiet
  unzip -qo "$TMP/esrgan.zip" 'models/*' realesrgan-ncnn-vulkan -d "$DADOS"
  chmod +x "$DADOS/realesrgan-ncnn-vulkan"
fi

install -m 755 "$DIR/wallpaper-ia" "$BIN/wallpaper-ia"
cat > "$APPS/local.wallpaperia.WallpaperIA.desktop" <<EOF
[Desktop Entry]
Type=Application
Name=Wallpaper IA
Comment=Cole um link e transforme a imagem em papel de fundo 4K com IA
Exec="$BIN/wallpaper-ia"
Icon=preferences-desktop-wallpaper
Terminal=false
Categories=Graphics;Utility;
Keywords=wallpaper;papel de parede;fundo;pinterest;upscale;
StartupWMClass=local.wallpaperia.WallpaperIA
EOF
echo "Pronto. Abra \"Wallpaper IA\" no menu de aplicativos."
