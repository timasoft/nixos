{
  pkgs,
  unstable,
  config,
  ...
}:

let
  inherit (config.lib.stylix.colors) withHashtag;

  palette = {
    primary = withHashtag.base0D;
    on_primary = withHashtag.base00;
    primary_container = withHashtag.base02;
    on_primary_container = withHashtag.base05;
    secondary = withHashtag.base0C;
    on_secondary = withHashtag.base00;
    secondary_container = withHashtag.base02;
    on_secondary_container = withHashtag.base05;
    tertiary = withHashtag.base0B;
    on_tertiary = withHashtag.base00;
    tertiary_container = withHashtag.base02;
    on_tertiary_container = withHashtag.base05;
    error = withHashtag.base08;
    on_error = withHashtag.base00;
    error_container = withHashtag.base02;
    on_error_container = withHashtag.base08;
    surface = withHashtag.base00;
    surface_container_low = withHashtag.base01;
    surface_container = withHashtag.base01;
    surface_container_high = withHashtag.base02;
    surface_container_highest = withHashtag.base02;
    on_surface = withHashtag.base05;
    on_surface_variant = withHashtag.base03;
    outline_variant = withHashtag.base02;
    hover = withHashtag.base04;
    on_hover = withHashtag.base00;
    shadow = withHashtag.base00;
    scrim = "#000000";
  };
in
{
  home.packages = [ unstable.luciole ];

  xdg.configFile."luciole/config.toml".source =
    (pkgs.formats.toml { }).generate "luciole-config.toml"
      {
        schema_version = 1;
        browser = {
          always_show_full_path = true;
          always_show_status_bar = true;
          always_show_tab_bar = false;
          background_opacity = 0.85;
          chooser_show_hidden = true;
          chooser_show_preview = true;
          chooser_start_folder = "last";
          compact_menus = false;
          disk_usage_limit = 0;
          remember_folder_views = true;
          show_hidden = true;
          show_items_column = true;
          show_new_folder_button = false;
          show_permanent_deletion = true;
        };
      };

  xdg.configFile."luciole/colors.toml".source =
    (pkgs.formats.toml { }).generate "luciole-colors.toml"
      {
        colors = palette;
        dark = palette;
      };
}
