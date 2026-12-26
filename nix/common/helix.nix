{ pkgs, unstable, ... }:

let
  myPythonPackages = pythonPackages: with pythonPackages; [
  ];
in 

{
  environment.systemPackages = with pkgs; [
    unstable.helix
  
    (python3.withPackages myPythonPackages)
    fzf
    yarn
    ctags
  
    # Telescope
    fd
    ripgrep

    # Tree sitter depenencies
    gcc
    tree-sitter
    git
    curl

    # Python language server
    pyright

    # Eclipse language server
    jdt-language-server 

    # Terraform language server
    terraform-ls

    # System clipboard
    xclip
  ];
}
