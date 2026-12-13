{ config, lib, pkgs, ... }:

{
	programs.neovim = {
	  enable = true;
	  defaultEditor = true;
	  extraPackages = with pkgs; [
	    ripgrep
	    fd
	    gcc
	    unzip
        # Rust toolchain & analyzer
        rustc
        cargo
        clippy
        rust-analyzer
        rustPlatform.rustLibSrc

        # Python LSP & linter/formatter
        pyright
        ruff
	  ];
	};
        
	xdg.configFile."nvim".source = 
	  config.lib.file.mkOutOfStoreSymlink "/home/andrew/nixos-config/home/modules/nvim";

	xdg.configFile."nvim/init.lua".enable = lib.mkForce false;
}

