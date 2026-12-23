{ pkgs, ... }:

{
  packages = with pkgs; [
    just

    cargo-audit
    cargo-deny
    cargo-release
    cargo-watch
  ];

  languages = {
    rust = {
      enable = true;
      channel = "stable";
      targets = [ "wasm32-unknown-unknown" ];

      lld.enable = true;
    };
  };
}
