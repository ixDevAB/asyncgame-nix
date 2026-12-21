{
  description = "async.game: board and card games with friends or new opponents, one turn at a time";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

  outputs =
    { self, nixpkgs }:
    let
      release = builtins.fromJSON (builtins.readFile ./release.json);
      pkgs = import nixpkgs {
        system = "x86_64-linux";
        config.allowUnfreePredicate = package: nixpkgs.lib.getName package == "asyncgame";
      };
      asyncgame = pkgs.callPackage ./package.nix {
        inherit (release) version;
        src = pkgs.fetchurl {
          url = "https://updates.async.game/async.game-${release.version}-linux-x86_64.tar.gz";
          inherit (release) hash;
        };
      };
    in
    {
      packages.x86_64-linux = {
        default = asyncgame;
        inherit asyncgame;
      };
      apps.x86_64-linux.default = {
        type = "app";
        program = nixpkgs.lib.getExe asyncgame;
        meta.description = asyncgame.meta.description;
      };
    };
}
