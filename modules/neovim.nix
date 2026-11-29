{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    lua5_1
    luarocks
    nodejs # Required by some LSPs
  ];
  programs.neovim = {
    enable = true;
    runtime = {
      "parser".source = pkgs.tree-sitter.withPlugins (p: [
        p.tree-sitter-norg
        p.tree-sitter-norg-meta
      ]);
    };
  };
}
