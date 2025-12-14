{config, pkgs, inputs,...}:{
  imports = [
    inputs.xremap-flake.nixosModules.default
  ];
  services.xremap = {
    withWlroots = true;
    userName = "synthia";
    config = {
      keymap = [
        {
	  name = "main maps";
	  remap = {};
	}
      ];
    };
  };
}
