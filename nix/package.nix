{
  lib,
  buildHomeAssistantComponent,
}:
let
  manifest = lib.importJSON ../custom_components/netgear_m6/manifest.json;
in
buildHomeAssistantComponent {
  owner = "pschmitt";
  domain = "netgear_m6";
  inherit (manifest) version;

  src = lib.fileset.toSource {
    root = ../.;
    fileset = ../custom_components;
  };

  meta = {
    description = "Home Assistant custom component: Netgear Nighthawk M6";
    homepage = "https://github.com/pschmitt/homeassistant-netgear-m6";
    changelog = "https://github.com/pschmitt/homeassistant-netgear-m6/releases";
    license = lib.licenses.gpl3Only;
    platforms = lib.platforms.linux;
  };
}
