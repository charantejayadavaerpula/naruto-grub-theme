# Naruto GRUB Theme

A minimal, dark and hardware-centric GRUB2 bootloader theme styled after the Naruto anime — featuring orange chakra accents on a sleek black background, complete with real-time CPU, RAM, and GPU hardware stats injected dynamically during installation.

## Features
- Dynamic Hardware Detection: Accurately fetches your CPU, accessible Base-10 RAM, and GPU/VGA information.
- Dedicated Power Buttons: Installs "Reboot" and "Poweroff" entries directly into your GRUB menu.
- Expansive OS Icon Support: Comes with pre-configured icons for Debian, Ubuntu, Arch, Fedora, Windows, and an `efi.png` fallback icon used automatically for any unidentified or new operating systems.

## Files
```
naruto-grub-theme/
├── theme.txt        ← main GRUB theme config
├── background.png   ← the wallpaper (Naruto meditating)
├── install.sh       ← automated installer and custom GRUB config injector
├── icons/           ← OS and Power icons folder
└── README.md
```

## Quick Install (Debian / Ubuntu / Arch / Fedora)
```bash
chmod +x install.sh
```

```bash
sudo bash install.sh
```

The installer script will:
1. Copy the theme to `/boot/grub/themes/naruto-grub-theme/`.
2. Extract hardware specifications and bake them into `theme.txt`.
3. Create `/etc/grub.d/41_custom_power` to add Reboot and Poweroff buttons matching the `restart` and `shutdown` icons in the `icons/` folder.
4. Set `GRUB_THEME` and `GRUB_GFXMODE=1920x1080` in `/etc/default/grub`.
5. Run `update-grub` (or `grub-mkconfig`) to apply everything.

Reboot to enjoy your new bootloader.

## Manual Install

```bash
# 1. Copy the files
sudo mkdir -p /boot/grub/themes/naruto-grub-theme
sudo cp -r ./* /boot/grub/themes/naruto-grub-theme/

# 2. Add to /etc/default/grub:
GRUB_THEME="/boot/grub/themes/naruto-grub-theme/theme.txt"
GRUB_GFXMODE=1920x1080,auto

# 3. Add Power Menu Entries (optional)
cat << 'EOF' | sudo tee /etc/grub.d/41_custom_power
#!/bin/sh
exec tail -n +3 $0
menuentry "Reboot" --class restart {
    reboot
}
menuentry "Poweroff" --class shutdown {
    halt
}
EOF
sudo chmod +x /etc/grub.d/41_custom_power

# 4. Update GRUB
sudo update-grub
```

## Unidentified OS Icons
By default, this theme copies `efi.png` to act as `unknown.png`. This means any unlisted, unidentified, or new operating systems popping up in the GRUB menu will beautifully fallback to an EFI logo, rather than showing a missing image graphical glitch.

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

# naruto-grub-theme
