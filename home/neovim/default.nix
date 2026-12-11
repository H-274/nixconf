{ config, pkgs, lib, ... }: {
  programs.neovim = {
    enable = true;
    plugins = with pkgs.vimPlugins; [
    ] ++ lib.optionals config.programs.texlive.enable [
      {
        plugin = vimtex;
        type = "lua";
        config = ''
          vim.g.vimtex_view_method = "zathura"
          vim.g.vimtex_compiler_method = "latexmk"
        '';
      }
    ];
  };
}
