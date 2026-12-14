{ pkgs, ... }:
let
  tex = pkgs.texliveSmall.withPackages (ps: with ps; [
    latexmk
    tikz-qtree
    changepage
    comment
    cases
    tkz-graph
    tkz-euclide
    rsfs
    algorithms
    algorithmicx
  ]);
in
{
  home.packages = with pkgs; [
    typst
    tex
    # typst-live
  ];
}
