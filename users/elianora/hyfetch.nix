{ ... }:

{
  config.programs.hyfetch.settings = {
    auto_detect_light_dark = true;
    backend = "fastfetch";
    color_align.mode = "horizontal";
    lightness = 0.65;
    mode = "rgb";
    preset = "bisexual";
    pride_month_disable = true;
  };
}
