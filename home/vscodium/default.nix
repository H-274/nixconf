{ config, pkgs, lib, ... }: {
  programs.vscodium = {
    enable = true;
    profiles.tex = lib.mkIf config.programs.texlive.enable {
      extensions = with pkgs.vscode-extensions; [
        james-yu.latex-workshop
      ];
      userSettings = {
        "latex-workshop.view.pdf.viewer" = "tab";
      };
    };
  };
}
