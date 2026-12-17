{ ... }:
{
  xdg.terminal-exec = {
    enable = true;
    settings.default = [ "kitty.desktop" ];
  };

  xdg.mimeApps = {
    enable = true;
    defaultApplications = {
      # Browser
      "text/html" = "firefox.desktop";
      "application/xhtml+xml" = "firefox.desktop";
      "x-scheme-handler/http" = "firefox.desktop";
      "x-scheme-handler/https" = "firefox.desktop";
      "x-scheme-handler/about" = "firefox.desktop";
      "x-scheme-handler/unknown" = "firefox.desktop";
      "application/pdf" = "firefox.desktop";

      # File manager
      "inode/directory" = "dev.noctalia.luciole.desktop";

      # Images
      "image/*" = "org.gnome.Loupe.desktop";

      # Video
      "video/*" = "mpv.desktop";

      # Audio
      "audio/*" = "tauonmb.desktop";

      # Text & code (exact keys override the glob)
      "text/*" = "nvim.desktop";
      "text/xml" = "nvim.desktop";
      "text/csv" = "calc.desktop";
      "application/json" = "nvim.desktop";
      "application/xml" = "nvim.desktop";
      "application/yaml" = "nvim.desktop";
      "application/x-yaml" = "nvim.desktop";
      "application/toml" = "nvim.desktop";
      "application/x-toml" = "nvim.desktop";
      "application/javascript" = "nvim.desktop";
      "application/typescript" = "nvim.desktop";
      "application/x-shellscript" = "nvim.desktop";
      "application/x-sh" = "nvim.desktop";
      "application/x-desktop" = "nvim.desktop";
      "application/json5" = "nvim.desktop";
      "application/x-php" = "nvim.desktop";
      "application/x-perl" = "nvim.desktop";
      "application/x-ruby" = "nvim.desktop";
      "application/sql" = "nvim.desktop";
      "application/vnd.dart" = "nvim.desktop";
      "application/x-ipynb+json" = "nvim.desktop";
      "application/x-troff-man" = "nvim.desktop";
      "application/x-tiled-tsx" = "nvim.desktop";

      # Office
      "application/msword" = "writer.desktop";
      "application/vnd.openxmlformats-officedocument.wordprocessingml.document" = "writer.desktop";
      "application/vnd.oasis.opendocument.text" = "writer.desktop";
      "application/rtf" = "writer.desktop";

      "application/vnd.ms-excel" = "calc.desktop";
      "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet" = "calc.desktop";
      "application/vnd.oasis.opendocument.spreadsheet" = "calc.desktop";

      "application/vnd.ms-powerpoint" = "impress.desktop";
      "application/vnd.openxmlformats-officedocument.presentationml.presentation" = "impress.desktop";
      "application/vnd.oasis.opendocument.presentation" = "impress.desktop";

      # Archives (Luciole browses/extracts)
      "application/zip" = "dev.noctalia.luciole.desktop";
      "application/x-tar" = "dev.noctalia.luciole.desktop";
      "application/gzip" = "dev.noctalia.luciole.desktop";
      "application/x-bzip2" = "dev.noctalia.luciole.desktop";
      "application/x-7z-compressed" = "dev.noctalia.luciole.desktop";
      "application/vnd.rar" = "dev.noctalia.luciole.desktop";
      "application/x-xz" = "dev.noctalia.luciole.desktop";
      "application/zstd" = "dev.noctalia.luciole.desktop";
      "application/x-lzma" = "dev.noctalia.luciole.desktop";
      "application/x-compressed-tar" = "dev.noctalia.luciole.desktop";
      "application/x-bzip-compressed-tar" = "dev.noctalia.luciole.desktop";
      "application/x-xz-compressed-tar" = "dev.noctalia.luciole.desktop";
      "application/x-zstd-compressed-tar" = "dev.noctalia.luciole.desktop";

      # Messengers
      "x-scheme-handler/tg" = "org.telegram.desktop.desktop";
      "x-scheme-handler/tonsite" = "org.telegram.desktop.desktop";
      "x-scheme-handler/ton" = "org.telegram.desktop.desktop";
      "x-scheme-handler/discord" = "discord.desktop";
      "x-scheme-handler/betterdiscord" = "discord.desktop";

      # Steam
      "x-scheme-handler/steam" = "steam.desktop";
      "x-scheme-handler/steamlink" = "steam.desktop";
    };
    associations.added = {
      "application/pdf" = [ "firefox.desktop" ];
    };
  };
}
