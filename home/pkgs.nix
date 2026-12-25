{
  config,
  pkgs,
  unstable,
  ambiwayPkg,
  ...
}:

{
  home.packages = with pkgs; [
    pipx
    neovide
    ghfetch
    onefetch
    yandex-music
    telegram-desktop
    unstable.prismlauncher
    (unstable.discord.override { withVencord = true; })
    # unstable.vesktop
    # unstable.betterdiscordctl
    nvtopPackages.nvidia
    libreoffice
    git-lfs
    nixfmt
    gimp
    loupe
    # kdePackages.kdenlive
    tauon
    ambiwayPkg
  ];

  programs.obs-studio.enable = true;
}
