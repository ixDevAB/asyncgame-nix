# async.game for Nix

Board and card games with friends or new opponents, one turn at a time. This flake packages the async.game client for `x86_64-linux`.

## Play

Try it without installing:

```sh
nix run github:ixDevAB/asyncgame-nix
```

Install it into your profile:

```sh
nix profile install github:ixDevAB/asyncgame-nix
```

## Update

When async.game says an update is ready, update it the way you installed it, then start it again.

From a profile:

```sh
nix profile upgrade asyncgame-nix
```

From your own flake, such as a NixOS or home-manager configuration that lists this flake as an input:

```sh
nix flake update asyncgame-nix
```

and rebuild.

## Which systems

On NixOS it just works: the graphics drivers come from your system.

With Nix on another Linux distribution, the app cannot see your system's graphics drivers. Start it through [nixGL](https://github.com/nix-community/nixGL), or install the tarball or the `.deb` from [async.game/linux](https://async.game/linux/) instead.
