{
  flake.nixosModules.network-tools = {pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      iperf3
      traceroute
      speedtest-cli
      netcat
      dig
      angryipscanner
    ];
  };
}
