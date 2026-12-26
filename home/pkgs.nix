{
  config,
  pkgs,
  unstable,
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
    # nvtopPackages.nvidia
    libreoffice
    nixfmt
    gimp
    kdePackages.kdenlive
    loupe
    tauon
  ];

  programs.obs-studio.enable = true;
}
