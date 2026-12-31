{
  xdg = {
    enable = true;
    autostart.enable = true;
    desktopEntries = builtins.listToAttrs (map (name: {
        inherit name;
        value = {
          name = "";
          noDisplay = true;
        };
      }) [
        "aerc"
        "btop"
        "fish"
        "nvim"
        "yazi"
        "nvtop"
        "org.neovim.nvim"
        "dev.zellij.Zellij"
      ]);
    mimeApps = {
      enable = true;
      defaultApplications = let
        browser = "firefox.desktop";
      in {
        "application/json" = ["org.gnome.TextEditor.desktop"];
        "application/pdf" = ["org.gnome.Papers.desktop"];
        "application/zip" = ["org.gnome.FileRoller.desktop"];
        "image/jpeg" = ["org.gnome.Loupe.desktop"];
        "image/jpg" = ["org.gnome.Loupe.desktop"];
        "image/png" = ["org.gnome.Loupe.desktop"];
        "image/svg+xml" = ["org.gnome.Loupe.desktop"];
        "text/html" = [browser];
        "text/markdown" = ["org.gnome.gitlab.somas.Apostrophe.desktop"];
        "text/plain" = ["org.gnome.TextEditor.desktop"];
        "video/webm" = ["org.gnome.Showtime.desktop"];
        "x-scheme-handler/about" = [browser];
        "x-scheme-handler/http" = [browser];
        "x-scheme-handler/https" = [browser];
        "x-scheme-handler/unknown" = [browser];
      };
    };
  };
}
