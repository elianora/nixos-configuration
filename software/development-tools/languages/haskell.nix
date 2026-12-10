{ ... }:

{
  config.home-manager.sharedModules = [
    ({ config, lib, pkgs, ... }: {
      options.software.development-tools.languages.haskell.enable = lib.mkEnableOption "Enable Haskell language support and tooling";
      config.home.packages = lib.optionals config.software.development-tools.languages.haskell.enable (with pkgs; [
        cabal-install
        ghc
        haskell-language-server
        haskellPackages.hakyll
        stack
      ]);
    })
  ];
}
