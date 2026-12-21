{ pkgs ? import <nixpkgs> {} }:

pkgs.stdenv.mkDerivation {
  pname = "access-os-artwork";
  version = "1.0";

  src = ./.;

  installPhase = ''
    # Install Wallpapers
    mkdir -p $out/share/backgrounds/access-os
    cp assets/wallpaper-*.png $out/share/backgrounds/access-os/

    # Install Logo
    mkdir -p $out/share/icons/hicolor/512x512/apps
    cp assets/logo.png $out/share/icons/hicolor/512x512/apps/access-os-logo.png

    # Create GNOME background XML (so it shows up in settings)
    mkdir -p $out/share/gnome-background-properties
    cat > $out/share/gnome-background-properties/access-os.xml <<EOF
<?xml version="1.0"?>
<!DOCTYPE wallpapers SYSTEM "gnome-wp-list.dtd">
<wallpapers>
  <wallpaper deleted="false">
    <name>access-OS Dark</name>
    <filename>$out/share/backgrounds/access-os/wallpaper-dark.png</filename>
    <options>zoom</options>
    <pcolor>#000000</pcolor>
    <scolor>#000000</scolor>
    <shade_type>solid</shade_type>
  </wallpaper>
  <wallpaper deleted="false">
    <name>access-OS Light</name>
    <filename>$out/share/backgrounds/access-os/wallpaper-light.png</filename>
    <options>zoom</options>
    <pcolor>#f5f5f4</pcolor>
    <scolor>#f5f5f4</scolor>
    <shade_type>solid</shade_type>
  </wallpaper>
  <wallpaper deleted="false">
    <name>Access OS Sound Rings</name>
    <filename>$out/share/backgrounds/access-os/wallpaper-sound-rings.png</filename>
    <options>zoom</options>
    <pcolor>#0a0a0a</pcolor>
    <scolor>#0a0a0a</scolor>
    <shade_type>solid</shade_type>
  </wallpaper>
  <wallpaper deleted="false">
    <name>Access OS Braille Dots</name>
    <filename>$out/share/backgrounds/access-os/wallpaper-braille-dots.png</filename>
    <options>zoom</options>
    <pcolor>#111111</pcolor>
    <scolor>#111111</scolor>
    <shade_type>solid</shade_type>
  </wallpaper>
  <wallpaper deleted="false">
    <name>Access OS Waveform</name>
    <filename>$out/share/backgrounds/access-os/wallpaper-waveform.png</filename>
    <options>zoom</options>
    <pcolor>#f7f5f0</pcolor>
    <scolor>#f7f5f0</scolor>
    <shade_type>solid</shade_type>
  </wallpaper>
</wallpapers>
EOF
  '';

  meta = with pkgs.lib; {
    description = "Official branding, wallpapers, and icons for access-OS.";
    license = licenses.mit;
    platforms = platforms.all;
  };
}
