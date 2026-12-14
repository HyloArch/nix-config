{ pkgs, ... }:
let
  tex = (
    pkgs.texlive.combine {
      inherit (pkgs.texlive)
        scheme-small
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
        ;
    }
  );
in
{
  home.packages = with pkgs; [
    typst
    tex
    # typst-live
  ];
}
