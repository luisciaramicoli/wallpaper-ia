# Wallpaper IA

Cole o link de uma imagem e ela vira um **papel de parede 4K** no GNOME. A ampliação é feita por IA na sua própria máquina.

Criei o programa porque muitos sites não disponibilizam a imagem em sua melhor qualidade.

## Como funciona

1. Baixa a imagem de um pin do Pinterest, de um link direto, da capa de uma página ou de um arquivo local.
2. Se ela estiver em pé, mostra prévias para girar à direita, à esquerda ou manter em pé.
3. Amplia com [Real-ESRGAN](https://github.com/xinntao/Real-ESRGAN), na placa de vídeo.
4. Ajusta para 3840×2160, salva em `~/Imagens/Wallpapers` e aplica como papel de parede.

## Requisitos

- Linux x86_64 com GNOME
- Placa de vídeo com Vulkan
- Python 3, Pillow, PyGObject, GTK 4, libadwaita e Zenity
- `curl` e `unzip` para a instalação

No Fedora:

```bash
sudo dnf install python3-pillow python3-gobject gtk4 libadwaita zenity vulkan-loader curl unzip
```

## Instalar

```bash
git clone https://github.com/luisciaramicoli/wallpaper-ia.git
cd wallpaper-ia
./instalar.sh
```

O instalador baixa o pacote oficial do Real-ESRGAN (cerca de 45 MB) e confere a integridade dele. O binário e os modelos não ficam neste repositório.

## Usar pelo terminal

```bash
wallpaper-ia "https://exemplo.com/imagem.jpg"
wallpaper-ia foto.png --lado direita
wallpaper-ia desenho.png --anime
wallpaper-ia foto.png --nao-aplicar --nome minha-foto
```

Veja todas as opções com `wallpaper-ia --help`.

## Créditos

A ampliação usa o Real-ESRGAN, de Xintao Wang e colaboradores, na versão ncnn/Vulkan.

As imagens continuam pertencendo aos seus autores. Respeite os direitos de uso de cada uma.
