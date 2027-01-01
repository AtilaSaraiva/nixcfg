# Virtual microphone with the 60 Hz mains hum (and its harmonics) filtered out.
# Temporary workaround for a hardware problem on juroscomposto, drop it once
# the source of the hum is fixed.
{ lib, ... }:

let
  # From `pactl list short sources`
  mic = "alsa_input.usb-Apple__Inc._USB-C_to_3.5mm_Headphone_Jack_Adapter_DWH547100V22FN5A2-00.mono-fallback";

  filters = [
    { name = "hp"; label = "bq_highpass"; control = { Freq = 80.0; Q = 0.707; }; }
    { name = "n60"; label = "bq_notch"; control = { Freq = 60.0; Q = 5.0; }; }
    { name = "n120"; label = "bq_notch"; control = { Freq = 120.0; Q = 20.0; }; }
    { name = "n180"; label = "bq_notch"; control = { Freq = 180.0; Q = 30.0; }; }
    { name = "n300"; label = "bq_notch"; control = { Freq = 300.0; Q = 40.0; }; }
  ];
in
{
  services.pipewire.extraConfig.pipewire."60-mic-dehum"."context.modules" = [
    {
      name = "libpipewire-module-filter-chain";
      args = {
        "node.description" = "Mic (hum removed)";
        "media.name" = "Mic (hum removed)";
        "filter.graph" = {
          nodes = map (f: f // { type = "builtin"; }) filters;
          # Chain every filter into the next one
          links = lib.zipListsWith (a: b: {
            output = "${a.name}:Out";
            input = "${b.name}:In";
          }) filters (lib.tail filters);
        };
        "audio.channels" = 1;
        "audio.position" = [ "MONO" ];
        "capture.props" = {
          "node.name" = "capture.mic_dehum";
          "node.passive" = true;
          "target.object" = mic;
        };
        "playback.props" = {
          "node.name" = "mic_dehum";
          "media.class" = "Audio/Source";
        };
      };
    }
  ];
}
