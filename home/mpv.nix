{ pkgs, unstable, ... }:

{
  programs.mpv = {
    enable = true;
    package = unstable.mpv;

    config = {
      vo = "gpu-next";
      gpu-api = "vulkan";
      vulkan-device = "Intel(R) Graphics (RPL-P)";
      hwdec = "vaapi-copy";

      dither-depth = 10;
      deband = true;
      deband-iterations = 2;

      correct-downscaling = true;
      linear-downscaling = true;
      sigmoid-upscaling = true;
      dscale = "mitchell";
      cscale = "ewa_lanczossoft";

      autocreate-playlist = "filter";
      directory-filter-types = "video,audio";
      directory-mode = "recursive";
      loop-playlist = "inf";
      keep-open = true;
      save-position-on-quit = true;
      osd-playing-msg = "\${playlist-pos-1}/\${playlist-count}";
      osd-playing-msg-duration = 3000;

      # subs
      sub-auto = "fuzzy";
      slang = "ru,en,eng";
      sub-font = "Monocraft";
      sub-font-size = 48;
      sub-border-size = 3;
      audio-file-auto = "fuzzy";

      screenshot-directory = "~/Изображения/Screenshots";
      screenshot-format = "png";
      autofit-larger = "90%x90%";
      ytdl-format = "bestvideo[height<=?1080]+bestaudio/best";
      tone-mapping = "spline";
      demuxer-max-bytes = "5GiB";
    };
  };

  home.packages = [ pkgs.yt-dlp ];

  xdg.configFile."yt-dlp/config".text = ''
    --cookies-from-browser firefox
  '';
}
