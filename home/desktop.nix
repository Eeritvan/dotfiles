{ pkgs, pkgs-stable, ... }: {
  imports = [
    ./git
    ./ssh
    ./zed
    ./zsh
    ./niri
    # ./tmux
    ./zen
    ./brave
    ./ghostty
    # ./pi
  ];

  home.pointerCursor = {
    enable = true;
    package = pkgs.bibata-cursors;
    name = "Bibata-Modern-Ice";
    size = 25;
    gtk.enable = true;
    x11.enable = true;
  };

  home.packages = [
    pkgs.ghostty
    pkgs.nautilus
    pkgs.nixd
    pkgs.nil

    pkgs-stable.discord
    pkgs.bruno
    pkgs.libinput
    pkgs.epic-games-launcher
    pkgs.github-copilot-cli

    pkgs.awww
    pkgs.devenv

    pkgs.obsidian

    # (pkgs.llama-cpp.override {
    #   cudaSupport = true;
    # })
    # inputs.llm-agents.packages.${pkgs.stdenv.hostPlatform.system}.pi
    # pkgs.statix
  ];

  # programs.ssh = {
  #   startAgent = true;
  #   agentPKCS11Whitelist = "${config.security.tpm2.pkcs11.package}/lib/*,/run/current-system/sw/lib/*";
  #   # pkcs11Provider = "/run/current-system/sw/lib/libtpm2_pkcs11.so";
  # };

  home = {
    username = "eeritvan";
    homeDirectory = "/home/eeritvan";
  };

  home.stateVersion = "27.05";
  programs.home-manager.enable = true;
}
