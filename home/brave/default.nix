{
  pkgs,
  ...
}:
{
  programs.chromium = {
    enable = true;
    package = pkgs.brave-origin;
    extensions = [
      "fmkadmapgofadopljbjfkapdkoienihi" # react dev tools
    ];
  };
}
