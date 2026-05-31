# Naruto GRUB Theme

A minimal, dark GRUB2 bootloader theme styled after the Naruto anime — orange chakra accents on a black background.

## Files
```
naruto-grub-theme/
├── theme.txt        ← main GRUB theme config
├── background.png   ← the wallpaper (Naruto meditating)
├── install.sh       ← automated installer
└── README.md
```

## Quick Install (Debian / Ubuntu / Arch / Fedora)

```bash
sudo bash install.sh
```

The script will:
1. Copy the theme to `/boot/grub/themes/naruto-grub-theme/`
2. Set `GRUB_THEME` and `GRUB_GFXMODE=1920x1080` in `/etc/default/grub`
3. Run `update-grub` (or `grub-mkconfig`)

Reboot and enjoy.

## Manual Install

```bash
sudo mkdir -p /boot/grub/themes/naruto-grub-theme
sudo cp -r ./* /boot/grub/themes/naruto-grub-theme/

# Add to /etc/default/grub:
GRUB_THEME="/boot/grub/themes/naruto-grub-theme/theme.txt"
GRUB_GFXMODE=1920x1080,auto

sudo update-grub
```

## OS Icons
Place 24×24 PNG icons named exactly as shown by `grub-script-check` in the `icons/` subfolder:
- `icons/ubuntu.png`
- `icons/windows.png`
- `icons/archlinux.png`
- `icons/fedora.png`

## Font note
The theme references `Rajdhani Bold` and `Rajdhani Regular`. If `grub-mkfont` is available and the font is installed on your system, the installer builds the `.pf2` files automatically. Otherwise GRUB falls back to its default font — the layout remains intact.

## Uninstall

```bash
sudo rm -rf /boot/grub/themes/naruto-grub-theme
# Remove the GRUB_THEME line from /etc/default/grub, then:
sudo update-grub
```

## Credits
Background art: CHARAN (as watermarked in the source image)
