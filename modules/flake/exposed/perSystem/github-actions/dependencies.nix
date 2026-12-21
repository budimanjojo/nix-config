{ lib, ... }:
let
  inherit (lib) mkOption types;
in
{
  options.actionsDependencies = mkOption {
    type = types.attrsOf types.str;
    internal = true;
    readOnly = true;
  };

  config.actionsDependencies = {
    actionsCheckout = "actions/checkout@3d3c42e5aac5ba805825da76410c181273ba90b1"; # v7.0.1
    nothingButNix = "wimpysworld/nothing-but-nix@b2574ec1cf1462bee0a34de0fb6ff11ad3c43cb2"; # v12
    actionsCache = "actions/cache@55cc8345863c7cc4c66a329aec7e433d2d1c52a9"; # v6.1.0
    installNixAction = "cachix/install-nix-action@8aa03977d8d733052d78f4e008a241fd1dbf36b3"; # v31.10.6"
    cachixActions = "cachix/cachix-action@982fc1dcbd6f7b2fc2fffb14df5755bd482f4a1d"; # v18
    createAppToken = "actions/create-github-app-token@acaece7d8da19e4b5d04e168913c70a76932682e"; # v3.5.0
    renovatebotGithubAction = "renovatebot/github-action@6207c0d561960041bfbfef7521f6603c895b286a"; # v48.0.4
    createPR = "peter-evans/create-pull-request@197560e40247a4a511e4a792e6dbcfbcabd37b03"; # v8.1.4
  };
}
