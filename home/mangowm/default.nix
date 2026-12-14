{ inputs, config, lib, ... }: 
let
  tags = builtins.genList (i: toString (i+1)) 9;
in
{
  imports = [
    inputs.mangowm.hmModules.mango
  ];

  wayland.windowManager.mango = {
    enable = true;
    settings = {
      exec_once = lib.mkIf config.programs.noctalia.enable "noctalia";
      source_optional = lib.mkIf config.programs.noctalia.enable "~/.config/mango/noctalia.conf";

      xkb_rules_layout = "ca";
      xkb_rules_variant = "multix";

      blur=1;
      blur_layer=0;
      blur_optimized=1;
      blur_params_num_passes=2;
      blur_params_radius=5;
      blur_params_noise=0.02;
      blur_params_brightness=0.9;
      blur_params_contrast=0.9;
      blur_params_saturation=1.0;

      shadows=1;
      layer_shadows=0;
      layer_animations=0;
      shadow_only_floating=0;
      shadows_size=4;
      shadows_blur=12;
      shadows_position_x=2;
      shadows_position_y=2;
      shadows_color="0c000000ff";

      bind = [
        "SUPER,r,reload_config"
        "SUPER,return,spawn,kitty"
        "SUPER,q,smartkillclient"
        "SUPER,f,togglefullscreen"
        "SUPER,left,focusdir,left"
        "SUPER,right,focusdir,right"
        "SUPER+SHIFT,p,centerwin"
        "SUPER+SHIFT,f,togglefloating"
        "SUPER+SHIFT,left,move_client,left"
        "SUPER+SHIFT,right,move_client,right"
        "SUPER+SHIFT,up,move_client,up"
        "SUPER+SHIFT,down,move_client,down"

        "SUPER,space,spawn,noctalia msg panel-toggle launcher"
        "SUPER,s,spawn,noctalia msg panel-toggle control-center"
        "SUPER,comma,spawn,noctalia msg settings-toggle"
        "NONE,Print,spawn,noctalia msg screenshot-region"
        "ALT,Print,spawn,noctalia msg screenshot-fullscreen pick"
        "NONE,XF86AudioRaiseVolume,spawn,noctalia msg volume-up"
        "NONE,XF86AudioLowerVolume,spawn,noctalia msg volume-down"
        "NONE,XF86AudioMute,spawn,noctalia msg volume-mute"
        "NONE,XF86MonBrightnessUp,spawn,noctalia msg brightness-up"
        "NONE,XF86MonBrightnessDown,spawn,noctalia msg brightness-down"
      ] ++ (map (t: "SUPER,${t},view,${t}") tags)
      ++ (map (t: "SUPER+SHIFT,${t},tag,${t}") tags);

      gesture_live=1;
      gesturebind = [
        "none,right,3,viewprev_have_client"
        "none,left,3,viewnext_have_client"
        "none,inward,2,enterworkspaceoverview,all"
        "none,outward,2,leaveworkspaceoverview"
      ];
    };
  };
}
