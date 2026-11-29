# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# [https://search.nixos.org/options](https://search.nixos.org/options) and in the NixOS manual (`nixos-help`).

{ config, lib, pkgs, ... }:

{
  imports = [
    # Include the results of the hardware scan.
    ./hardware-configuration.nix
  ];

  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Broadcom BCM4331 wl driver (CRITICAL for your WiFi)
  boot.kernelModules = [ "wl" ];
  boot.initrd.kernelModules = [ "kvm-intel" "wl" ];
  boot.extraModulePackages = with config.boot.kernelPackages; [ broadcom_sta ];
  boot.blacklistedKernelModules = [ "b43" "ssb" "brcmfmac" "brcmsmac" "bcma" ];

  networking.hostName = "nixos"; # Define your hostname.

  # WPA supplicant WiFi (REPLACES NetworkManager - more reliable for Broadcom)
  # networking.wireless.enable = true;
  # networking.wireless.networks = {
  #  "Dummy Network" = {
   # psk = "DummyPass";
   # }
    #"Dummy Network 2" = {
     # psk = "Dummypass2";
    #};
  #};

  networking.wireless = {
    enable = true;
    networks = {
      "Name of Wifi Network" = {
        psk = "#password";
      };

      "Alt wirless network" = {
        psk = "#AltPassword";
      };
    };
  };

  # Unfree + Broadcom driver permissions
  nixpkgs.config.allowUnfree = true;
  nixpkgs.config.permittedInsecurePackages = [ "broadcom-sta-6.30.223.271-59-6.12.77" ];
  hardware.enableAllFirmware = true;

  # Set your time zone.
  time.timeZone = "America/Denver";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_US.UTF-8";
    LC_IDENTIFICATION = "en_US.UTF-8";
    LC_MEASUREMENT = "en_US.UTF-8";
    LC_MONETARY = "en_US.UTF-8";
    LC_NAME = "en_US.UTF-8";
    LC_NUMERIC = "en_US.UTF-8";
    LC_PAPER = "en_US.UTF-8";
    LC_TELEPHONE = "en_US.UTF-8";
    LC_TIME = "en_US.UTF-8";
  };

  # Enable the X11 windowing system.
  services.xserver.enable = true;

  # Enable KDE Plasma Desktop
  services.displayManager.sddm.enable = true;
  services.desktopManager.plasma6.enable = true;

  # Configure keymap in X11
  services.xserver.xkb.layout = "us";

  # Enable CUPS to print documents.
  services.printing.enable = true;

  # Enable sound with pipewire.
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  # Define a user account. Don't forget to set a password with 'passwd'.
  users.users.admin = {
    isNormalUser = true;
    description = "description";
    extraGroups = [ "networkmanager" "wheel" ]; # Enable sudo
    packages = with pkgs; [
      kdePackages.kate
    ];
  };

  # Install firefox.
  programs.firefox.enable = true;

  # List packages installed in system profile.
  environment.systemPackages = with pkgs; [
    vim # Do not forget to add an editor to edit configuration.nix!
    wget
    curl
    xclip
    dmidecode
    pciutils
    usbutils
    wirelesstools
  ];

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It's perfectly fine and recommended to leave
  # this value at the release version of the first install.
  system.stateVersion = "25.11"; # Did you read the comment?
}
