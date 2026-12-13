{pkgs, ...}: {
  home.packages = with pkgs; [
    eden
    heroic
    openra
    openrct2
    openttd
    pandora-launcher
    prismlauncher
    ryubing
    vintagestory
  ];
}
