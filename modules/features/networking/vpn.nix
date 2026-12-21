{
  flake.nixosModules.vpn = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      proton-vpn-cli
    ];
    # to sign in: `protonvpn signin [username]`
    # connect/disconnect: `protonvpn connect`, `protonvpn disconnect`
    # A country can be specified with `--country [country]`, e.g. `--country US` or `--country "United States"`
    # to set options: `protonvpn config set [option] [setting][setting 2]`
    # to set blocker: `protonvpn config set netshield malware-ads-trackers`
  };
}
