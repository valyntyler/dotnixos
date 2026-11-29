{config, ...}: {
  programs.firefox = {
    enable = true;
    configPath = "${config.xdg.configHome}/mozilla/firefox";
    policies = {
      PasswordManagerEnabled = false;
      DisableTelemetry = true;
      EnableTrackingProtection = {
        Value = true;
        Locked = true;
        Cryptomining = true;
        Fingerprinting = true;
      };
      FirefoxSuggest = {
        WebSuggestions = false;
        SponsoredSuggestions = false;
        ImproveSuggest = false;
        Locked = true;
      };
      DisablePocket = true;
      DisplayBookmarksToolbar = "never";
      ExtensionSettings = {
        "uBlock0@raymondhill.net" = {
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/ublock-origin/latest.xpi";
          installation_mode = "force_installed";
          private_browsing = true;
        };
        "jid1-MnnxcxisBPnSXQ@jetpack" = {
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/privacy-badger17/latest.xpi";
          installation_mode = "force_installed";
          private_browsing = true;
        };
        "{446900e4-71c2-419f-a6a7-df9c091e268b}" = {
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/bitwarden-password-manager/latest.xpi";
          installation_mode = "force_installed";
          private_browsing = true;
        };
      };
    };

    profiles = let
      isDefault = false;
      search = {
        default = "DuckDuckGo";
        force = true;
        order = ["DuckDuckGo"];
        engines = {
          # disable defaults
          bing.metaData.hidden = true;
          ebay-nl.metaData.hidden = true;
          ebay.metaData.hidden = true;
          ecosia.metaData.hidden = true;
          google.metaData.hidden = true;
          perplexity.metaData.hidden = true;
          qwant.metaData.hidden = true;
          startpage.metaData.hidden = true;
          wikipedia.metaData.hidden = true;
        };
      };
    in {
      "work" = {
        id = 0;
        isDefault = true;
        search =
          search
          // {
            order = ["DuckDuckGo" "Nix Packages" "MyNixOS"];
            engines = {
              "Nix Packages" = {
                urls = [{template = "https://search.nixos.org/packages?type=packages&query={searchTerms}";}];
                iconMapObj."16" = "https://search.nixos.org/favicon.png";
                definedAliases = ["@np"];
              };

              "NixOS Wiki" = {
                urls = [{template = "https://wiki.nixos.org/w/index.php?search={searchTerms}";}];
                iconMapObj."16" = "https://wiki.nixos.org/favicon.ico";
                definedAliases = ["@nw"];
              };

              "MyNixOS" = {
                urls = [{template = "https://mynixos.com/search?q={searchTerms}";}];
                iconMapObj."16" = "https://mynixos.com/favicon-dark.svg";
                definedAliases = ["@mn"];
              };

              "NVF Options" = {
                urls = [{template = "https://nvf.notashelf.dev/search.html?q={searchTerms}";}];
                iconMapObj."16" = "https://github.com/NotAShelf/nvf/blob/main/.github/assets/nvf-logo-work.svg";
                definedAliases = ["@vf"];
              };

              "Github" = {
                urls = [{template = "https://github.com/search?q={searchTerms}";}];
                iconMapObj."16" = "https://github.com/favicon.ico";
                definedAliases = ["@gh"];
              };

              # disable defaults
              bing.metaData.hidden = true;
              ebay-nl.metaData.hidden = true;
              ebay.metaData.hidden = true;
              ecosia.metaData.hidden = true;
              google.metaData.hidden = true;
              perplexity.metaData.hidden = true;
              qwant.metaData.hidden = true;
              startpage.metaData.hidden = true;
              wikipedia.metaData.hidden = true;
            };
          };
      };

      "self" = {
        inherit isDefault search;
        id = 1;
      };

      "music" = {
        inherit isDefault search;
        id = 2;
      };

      "uni" = {
        inherit isDefault search;
        id = 3;
        settings = {
          "browser.newtabpage.activity-stream.showSponsored" = false;
          "browser.newtabpage.activity-stream.showSponsoredTopSites" = false;
          "browser.newtabpage.pinned" = [
            {
              title = "Osiris";
              url = "https://utwente.osiris-student.nl/home";
            }
            {
              title = "Time Edit";
              url = "https://cloud.timeedit.net/nl_utwente/web/student/";
            }
            {
              title = "Canvas";
              url = "https://canvas.utwente.nl/";
            }
            {
              title = "Horus";
              url = "https://horus.apps.utwente.nl/courses";
            }
            {
              title = "Gitlab";
              url = "https://gitlab.utwente.nl/";
            }
            {
              title = "Matrix";
              url = "https://chat.eemcs.utwente.nl/home/";
            }
            {
              title = "Outlook";
              url = "https://outlook.office.com/mail/";
            }
            {
              title = "Planner";
              url = "https://eemcs.planner.utwente.nl/";
            }
          ];
        };
      };

      "ia" = {
        inherit isDefault search;
        id = 4;
      };

      "indev" = {
        inherit isDefault search;
        id = 5;
        settings = {
          "browser.newtabpage.activity-stream.showSponsored" = false;
          "browser.newtabpage.activity-stream.showSponsoredTopSites" = false;
          "browser.newtabpage.pinned" = [
            {
              title = "Website";
              url = "https://indevmeetup.nl/";
            }
            {
              title = "Cloud";
              url = "https://cloud.indevmeetup.nl/";
            }
            {
              title = "Vault";
              url = "https://vault.indevmeetup.nl/";
            }
          ];
        };
      };
    };
  };
}
