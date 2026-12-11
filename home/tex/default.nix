{ config, pkgs, ... }: {
  programs.texlive = {
    enable = true;
    extraPackages = tpkgs: {
      inherit (tpkgs)
        scheme-medium
        amsmath
        biblatex
        biber
        geometry
        hyperref
        latexmk;
    };
  };

  programs.zathura = {
    enable = config.programs.neovim.enable;
    options = {
      synctex = true;
      synctex-editor-command = "nvim --headless -c \"VimtexInverseSearch %{line} '%{input}'\"";
    };
  };
}
