{ pkgs, ... }:
let
  commonExtensions = with pkgs.vscode-extensions; [
    # Core
    jdinhlife.gruvbox
    pkief.material-icon-theme
    pkief.material-product-icons
    zhuangtongfa.material-theme
    usernamehw.errorlens
    eamodio.gitlens
    esbenp.prettier-vscode
    oderwat.indent-rainbow
    mkhl.direnv

    # Vim mode
    vscodevim.vim

    # Nix
    jnoortheen.nix-ide

    # Rust
    rust-lang.rust-analyzer
    tamasfe.even-better-toml

    wakatime.vscode-wakatime
  ];

  commonSettings = {
    "workbench.colorTheme" = "Community Material Theme Darker";
    "workbench.iconTheme" = "material-icon-theme";
    "editor.tabSize" = 2;
    "editor.fontFamily" = "'FiraCode Nerd Font', 'JetBrainsMono Nerd Font', monospace";
    "files.autoSave" = "afterDelay";
    "update.mode" = "none";
    "telemetry.telemetryLevel" = "off";
    "editor.fontSize" = 14;
    "chat.disableAIFeatures" = true;

    # Nix
    "nix.enableLanguageServer" = true;
    "nix.serverPath" = "nixd";
    # "nix.formatterPath" = "nixfmt";

    "nix.serverSettings" = {
      "nixd" = {
        "formatting" = {
          "command" = [ "nixfmt" ];
        };
      };
    };

    "[nix]" = {
      "editor.defaultFormatter" = "jnoortheen.nix-ide";
      "editor.formatOnSave" = true;
    };

    "nix.formatterPath" = "nixfmt";

    # Rust
    "rust-analyzer.completion.callable.snippets" = "fill_arguments";
    "rust-analyzer.checkOnSave.command" = "clippy";
    "[rust]" = {
      "editor.defaultFormatter" = "rust-lang.rust-analyzer";
      "editor.formatOnSave" = true;
    };

    "chat.agent.enabled" = false;
    "terminal.integrated.initialHint" = false;

    # Vim Mode
    "vim.easymotion" = true;
    "vim.incsearch" = true;
    "vim.useSystemClipboard" = true;
    "vim.useCtrlKeys" = true;
    "vim.hlsearch" = true;
    "vim.leader" = "<space>";

    "vim.normalModeKeyBindings" = [
      {
        "before" = [
          "leader"
          "w"
        ];
        "commands" = [
          "workbench.action.files.save"
        ];
      }

      {
        "before" = [
          "leader"
          "o"
        ];
        "commands" = [
          "workbench.view.explorer"
        ];
      }

      {
        "before" = [
          "leader"
          "t"
        ];
        "commands" = [
          "workbench.action.terminal.toggleTerminal"
        ];
      }
    ];
  };
in
{
  programs.vscode = {
    enable = true;
    package = pkgs.vscode-fhs;
    mutableExtensionsDir = true;

    # Common
    profiles = {
      # Default profile
      default = {
        extensions = with pkgs.vscode-extensions; [ ] ++ commonExtensions;

        userSettings = { } // commonSettings;
      };

      flutterman = {
        extensions =
          with pkgs.vscode-extensions;
          [
            # Dart & Flutter
            dart-code.dart-code
            dart-code.flutter
          ]
          ++ commonExtensions;

        userSettings = {
          # Dart & Flutter
          "dart.openDevTools" = "flutter";
          "dart.debugExternalPackageLibraries" = false;
          "dart.debugSdkLibraries" = false;
          "dart.lineLength" = 120;
          "[dart]" = {
            "editor.formatOnSave" = true;
            "editor.formatOnType" = true;
            "editor.selectionHighlight" = false;
            "editor.suggest.snippetsPreventQuickSuggestions" = false;
            "editor.extractMethodOnType" = true;
          };
        }
        // commonSettings;
      };
    };
  };
}
