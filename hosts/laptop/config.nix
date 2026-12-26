{
   inputs,
   pkgs,
   ...
}: {
   imports = [
      inputs.hardware.nixosModules.framework-13-7040-amd
   ];

   swapDevices = [
	{device = "/swapfile"; size=16384;}
   ];

   home-manager.users.solina.xdg.configFile."niri/display.kdl".source = ./niri-display.kdl;
   
   system.stateVersion = "23.05";
   networking.hostName = "NixOS-Laptop";

   environment.systemPackages = with pkgs; [
      coreutils-full
      git
      fastfetch
      github-cli
      neovim
      fzf
      eza
      rcs
      bat
      w3m

      brightnessctl
   ];
}

