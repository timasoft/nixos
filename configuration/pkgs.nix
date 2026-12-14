{ config, pkgs, unstable, ... }:

{
  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
    # unstable.hyprland
    swaybg
    # hyprshot
    zoxide
    vulkan-tools
    ly
    jq
    fd
    eza
    dust
    ncdu
    bat
    bat-extras.core
    tokei
    git
    upower
    swaynotificationcenter
    kitty
    mc
    fzf
    yazi
    mangohud
    btop-cuda
    killall
    pavucontrol
    fastfetch
    unstable.fetch
    pfetch
    gsimplecal
    cliphist
    wl-clipboard
    home-manager
    nftables
    neovim
    flatpak
    unstable.fishPlugins.tide
    # hyprland-qt-support
    # hyprsysteminfo
    gpu-screen-recorder-gtk
    libqalculate
    swappy
    wget
    wf-recorder
    byedpi
    adwsteamgtk
    unstable.mpv
    ripgrep
    nix-output-monitor
    nvd
    # unstable.hyprviz
    unstable.niri
    xwayland-satellite
    cava
    virt-manager
    delta
    unstable.llamaPackages.llama-cpp
    unstable.opencode
    systemctl-tui
    gh
    rom
  ];

  fonts.packages = with pkgs; [
    monocraft
    nerd-fonts.symbols-only
  ];

  # programs.hyprland.enable = true;

  programs.firefox.enable = true;

  programs.fish = {
    enable = true;
  };

  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    # gamescopeSession.enable = true;
    extraCompatPackages = [
      pkgs.proton-ge-bin
    ];
  };

  programs.gamescope = {
    enable = true;
    capSysNice = true;
  };

  programs.gamemode.enable = true;

  programs.zoxide.enableFishIntegration = true;

  programs.gpu-screen-recorder.enable = true;

  programs.dconf.enable = true;
}
