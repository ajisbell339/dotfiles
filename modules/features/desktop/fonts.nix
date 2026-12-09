{
	flake.nixosModules.fonts = {pkgs, ...}: {
		fonts.packages = with pkgs; [
			nerd-fonts.iosevka
			font-awesome
			nerd-fonts.jetbrains-mono
			adwaita-fonts
			monocraft
		];
	};
}
