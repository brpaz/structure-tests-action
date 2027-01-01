{ pkgs, ... }:

{
  dotenv.enable = true;

  packages = with pkgs; [
    actionlint
    commitlint-rs
    gitleaks
    go-task
    lefthook
    shellcheck
    zizmor
  ];

  enterShell = ''
    lefthook install
  '';

  enterTest = ''
    task ci
  '';
}
