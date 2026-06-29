{ config, pkgs, modulesPath, ... }:

{
  imports = [
    ./hardware-configuration.nix
    "${modulesPath}/profiles/qemu-guest.nix"
  ];

  networking.hostName = "nixos-vm";
  networking.firewall = {
    enable = true;
    allowedTCPPorts = [ 22 ];
    trustedInterfaces = [ "tailscale0" ];
    allowedUDPPorts = [ config.services.tailscale.port ];
  };

  time.timeZone = "Asia/Seoul";

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  services.qemuGuest.enable = true;
  services.openssh.enable = true;
  services.fstrim.enable = true;
  services.tailscale.enable = true;

  users.users.gmmyung = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" ];
    initialPassword = "changeme";
  };

  security.sudo.wheelNeedsPassword = false;

  programs.nix-ld.enable = true;

  environment.enableAllTerminfo = true;
  environment.systemPackages = with pkgs; [
    vim
    git
    curl
    wget
  ];

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 14d";
  };

  nix.settings.auto-optimise-store = true;

  system.stateVersion = "26.05";
}
