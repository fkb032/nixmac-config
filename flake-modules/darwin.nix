# Darwin system configurations
{ inputs, self, ... }:

let
  users = import ../users;
  lib = inputs.nixpkgs.lib;
  user = users.primary;
in
{
  flake = {
    darwinConfigurations = {
      "My-MacBook-Pro" = inputs.darwin.lib.darwinSystem {
        system = "aarch64-darwin";
        specialArgs = {
          inherit inputs self user;
          hostname = "My-MacBook-Pro";
        };
        modules = [
          # Determinate Nix
          inputs.determinate.darwinModules.default

          # nixmac privileged modules (do not modify)
          ../.nixmac

          # Home Manager integration
          inputs.home-manager.darwinModules.home-manager

          # System configuration
          {
            system.stateVersion = 6;
            nix.enable = false;

            system.primaryUser = user.username;

            # Allow unfree packages
            nixpkgs.config.allowUnfree = true;

            # ── Nix Settings ─────────────────────────────────────────────

            environment.etc."nix/nix.custom.conf".text = lib.concatStringsSep "\n" [
              "eval-cores = 0"
              "extra-experimental-features = build-time-fetch-tree parallel-eval"
              "trusted-users = root ${user.username}"
              ""
            ];

            determinate-nix.customSettings = {
              eval-cores = 0;
              extra-experimental-features = [
                "build-time-fetch-tree"
                "parallel-eval"
              ];
            };

            # ── macOS System Defaults ────────────────────────────────────

            # Dock: left side, tiny icons, autohide, magnification
            system.defaults.dock = {
              autohide = true;
              orientation = "left";
              tilesize = 16;
              magnification = true;
              largesize = 66;
              show-recents = false;
              mru-spaces = false;
              show-process-indicators = true;
              launchanim = true;
              # Bottom-right hot corner: Quick Note (14)
              wvous-br-corner = 14;
              # Disable other hot corners
              wvous-bl-corner = 1;
              wvous-tr-corner = 1;
              wvous-tl-corner = 1;
            };

            # Finder: list view, path bar, status bar
            system.defaults.finder = {
              ShowPathbar = true;
              ShowStatusBar = true;
              AppleShowAllFiles = false;
              AppleShowAllExtensions = true;
              FXPreferredViewStyle = "Nlsv";
              FXEnableExtensionChangeWarning = false;
              QuitMenuItem = true;
              ShowExternalHardDrivesOnDesktop = true;
              ShowHardDrivesOnDesktop = false;
            };

            # Global preferences
            system.defaults.NSGlobalDomain = {
              # Appearance
              AppleInterfaceStyle = "Dark";
              AppleShowScrollBars = "Always";

              # Keyboard
              KeyRepeat = 120;
              InitialKeyRepeat = 68;

              # Text input
              NSAutomaticCapitalizationEnabled = true;
              NSAutomaticPeriodSubstitutionEnabled = true;
              NSAutomaticSpellingCorrectionEnabled = false;
              NSAutomaticQuoteSubstitutionEnabled = false;
              NSAutomaticDashSubstitutionEnabled = false;

              # Navigation
              AppleEnableSwipeNavigateWithScrolls = false;

              # Dialogs
              NSNavPanelExpandedStateForSaveMode = true;
              NSNavPanelExpandedStateForSaveMode2 = true;
              NSDocumentSaveNewDocumentsToCloud = false;

              # Window behavior
              NSTableViewDefaultSizeMode = 2;

              # Scrolling
              "com.apple.swipescrolldirection" = true;
            };

            # Trackpad
            system.defaults.trackpad = {
              Clicking = false;
              TrackpadRightClick = true;
              TrackpadThreeFingerDrag = false;
            };

            # Screenshots: save to ~/Screenshots, no thumbnail
            system.defaults.screencapture = {
              location = "~/Screenshots";
              show-thumbnail = false;
              type = "png";
            };

            # Menu bar clock
            system.defaults.menuExtraClock = {
              Show24Hour = false;
              ShowDayOfWeek = true;
              ShowSeconds = false;
            };

            # Login window
            system.defaults.loginwindow = {
              GuestEnabled = false;
            };

            # Window Manager (Stage Manager off)
            system.defaults.WindowManager = {
              GloballyEnabled = false;
              HideDesktop = true;
              StandardHideWidgets = false;
            };

            # Control Center
            system.defaults.controlcenter = {
              BatteryShowPercentage = true;
              Bluetooth = true;
              FocusModes = true;
              Sound = true;
            };

            # Settings not directly exposed by nix-darwin modules
            system.defaults.CustomUserPreferences = {
              # AppleMiniaturizeOnDoubleClick (NSGlobalDomain)
              "-g" = {
                AppleMiniaturizeOnDoubleClick = false;
              };
              # Hot corner modifiers (com.apple.dock)
              "com.apple.dock" = {
                wvous-br-modifier = 0;
                wvous-bl-modifier = 0;
                wvous-tr-modifier = 0;
                wvous-tl-modifier = 0;
              };
            };

            # ── Homebrew ─────────────────────────────────────────────────

            homebrew = {
              enable = true;

              onActivation = {
                # Set to "zap" once you're confident the list is complete
                cleanup = "none";
                autoUpdate = true;
                upgrade = false;
              };

              taps = [
                "antoniorodr/memo"
                "openhue/cli"
                "oven-sh/bun"
                "steipete/tap"
                "supabase/tap"
                "xdevplatform/tap"
                "yakitrak/yakitrak"
              ];

              # CLI tools managed by Homebrew
              brews = [
                "fswatch"
                "gemini-cli"
                "gh"
                "github-mcp-server"
                "go"
                "himalaya"
                "openai-whisper"
                "pandoc"
                "pipx"
                "poppler"
                "postgresql@14"
                "ripgrep"
                "rust"
                "step"
                "tmux"
                "uv"
                "yt-dlp"
                # Custom taps
                "antoniorodr/memo/memo"
                "openhue/cli/openhue-cli"
                "oven-sh/bun/bun"
                "steipete/tap/camsnap"
                "steipete/tap/gifgrep"
                "steipete/tap/gogcli"
                "steipete/tap/goplaces"
                "steipete/tap/imsg"
                "steipete/tap/ordercli"
                "steipete/tap/peekaboo"
                "steipete/tap/remindctl"
                "steipete/tap/sag"
                "steipete/tap/songsee"
                "steipete/tap/summarize"
                "steipete/tap/wacli"
                "supabase/tap/supabase"
                "yakitrak/yakitrak/obsidian-cli"
              ];

              # GUI apps managed by Homebrew Cask
              casks = [
                "1password"
                "1password-cli"
                "alfred"
                "arduino-ide"
                "blackhole-2ch"
                "chatgpt"
                "cleanshot"
                "codexbar"
                "cursor"
                "dropbox"
                "github"
                "google-chrome"
                "google-drive"
                "grammarly-desktop"
                "libreoffice"
                "linear-linear"
                "logi-options-plus"
                "microsoft-office"
                "obsidian"
                "slack"
                "spotify"
                "tailscale"
                "teamviewer-host"
                "todoist"
                "warp"
                "whatsapp"
                "zed"
                "zoom"
                # Additional apps
                "flux"
                "iterm2"
                # Fonts
                "font-hack"
              ];
            };

            # ── Home Manager ─────────────────────────────────────────────

            home-manager = {
              useGlobalPkgs = true;
              useUserPackages = true;
              extraSpecialArgs = {
                inherit inputs self user;
                hostname = "My-MacBook-Pro";
              };
              users.${user.username} = { pkgs, ... }: {
                imports = [
                  inputs.catppuccin.homeModules.catppuccin
                ];
                home.username = user.username;
                home.homeDirectory = lib.mkForce user.homeDirectory;
                home.stateVersion = "24.05";

                # ── Packages (via Nix) ──
                home.packages = with pkgs; [
                  # Ruby / Rails
                  ruby
                  rubyPackages.rails
                  nodejs_20
                  yarn
                  sqlite
                  pkg-config
                  openssl

                  # PHP
                  php
                  phpPackages.composer

                  # Fonts (managed by Nix, installed to ~/.local/share/fonts)
                  jetbrains-mono
                ];

                # ── Git ──
                programs.git = {
                  enable = true;
                  lfs.enable = true;
                  settings = {
                    user = {
                      name = "Your Name";
                      email = "you@example.com";
                    };
                    alias = {
                      st = "status";
                    };
                  };
                  # Commit signing via 1Password's SSH agent.
                  # Enable by setting `gitKey` in users/default.nix and flipping
                  # `signByDefault` to true. Requires 1Password + SSH agent set up.
                  signing = {
                    format = "ssh";
                    signer = "/Applications/1Password.app/Contents/MacOS/op-ssh-sign";
                    signByDefault = false;
                    key = user.gitKey;
                  };
                };

                # ── SSH (1Password agent) ──
                programs.ssh = {
                  enable = true;
                  matchBlocks = {
                    "*" = {
                      extraOptions = {
                        IdentityAgent = "\"~/Library/Group Containers/2BUA8C4S2C.com.1password/t/agent.sock\"";
                      };
                    };
                    "github.com" = {
                      hostname = "github.com";
                      user = "git";
                      extraOptions = {
                        IdentityAgent = "~/.1password/agent.sock";
                      };
                    };
                  };
                };

                # ── Tmux ──
                programs.tmux = {
                  enable = true;
                  mouse = true;
                  extraConfig = ''
                    # Pane navigation with Option + arrows
                    bind -n M-Left select-pane -L
                    bind -n M-Right select-pane -R
                    bind -n M-Up select-pane -U
                    bind -n M-Down select-pane -D
                  '';
                };

                # ── Zsh ──
                programs.zsh = {
                  enable = true;

                  initContent = ''
                    # Warp terminal title integration
                    set-title() {
                      export WARP_DISABLE_AUTO_TITLE=true
                      print -Pn "\e]0;%~\a"
                    }
                    precmd_functions+=(set-title)

                    # Bun
                    export BUN_INSTALL="$HOME/.bun"
                    export PATH="$BUN_INSTALL/bin:$PATH"

                    # Local bin
                    export PATH="$HOME/.local/bin:$PATH"

                    # pnpm
                    export PNPM_HOME="$HOME/Library/pnpm"
                    case ":$PATH:" in
                      *":$PNPM_HOME:"*) ;;
                      *) export PATH="$PNPM_HOME:$PATH" ;;
                    esac

                    # Cargo / Rust (rustup-managed)
                    [[ -f "$HOME/.cargo/env" ]] && source "$HOME/.cargo/env"

                    # NVM
                    export NVM_DIR="$HOME/.nvm"
                    [ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
                    [ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"

                    # Homebrew
                    eval "$(/opt/homebrew/bin/brew shellenv)"

                    # Claude Code workspace helpers
                    [[ -f "$HOME/.claude-dispatch/helpers.sh" ]] && source "$HOME/.claude-dispatch/helpers.sh"

                    # Source secrets (API keys etc.) from a separate untracked file
                    [[ -f "$HOME/.secrets.sh" ]] && source "$HOME/.secrets.sh"
                  '';
                };

                # ── Direnv ──
                programs.direnv = {
                  enable = true;
                  nix-direnv.enable = true;
                };
              };
            };
          }
        ];
      };
    };
  };
}
