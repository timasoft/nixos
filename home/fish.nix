{ config, unstable, ... }:

{
  programs.fish = {
    enable = true;
    shellInit = ''
      set -g fish_greeting ""

      function y
          set tmp (mktemp -t "yazi-cwd.XXXXXX")
          yazi $argv --cwd-file="$tmp"
          if read -z cwd < "$tmp"; and [ -n "$cwd" ]; and [ "$cwd" != "$PWD" ]
              builtin cd -- "$cwd"
          end
          rm -f -- "$tmp"
      end
    '';
    interactiveShellInit = ''
      pfetch
      zoxide init fish | source
    '';
    loginShellInit = ''
      if not contains $HOME/.local/bin $fish_user_paths
        set -U fish_user_paths $HOME/.local/bin $fish_user_paths
      end
    '';
    shellAliases = {
      ls = "eza --git --icons";
      lt = "ls --tree";
      lt2 = "ls --tree --level=2";
      q = "exit";
      mountusb = "udisksctl mount -b /dev/(lsblk -J -o NAME,TRAN | jq -r '.blockdevices[] | select(.tran==\"usb\") | .name' | head -1)\"1\"";
      unmountusb = "udisksctl unmount -b /dev/(lsblk -J -o NAME,TRAN | jq -r '.blockdevices[] | select(.tran==\"usb\") | .name' | head -1)\"1\"";
      d = "nvim -c 'Diff'";
      opencode = "LC_ALL=C command opencode";
    };
  };
}
