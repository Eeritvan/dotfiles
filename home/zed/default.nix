{ pkgs, ... }: {
  programs.zed-editor = {
    enable = true;
    package = pkgs.zed-editor;
    extensions = [
      "html"
      "toml"
      "dockerfile"
      "nix"
      "sql"
      "nginx"
      "graphql"
      "make"
      "oxc"
      "git-firefly"
      "colored-zed-icons-theme"
      "xml"
    ];
    userSettings = {
      agent_servers = {
        pi-acp = {
          default_config_options =  {
            thought_level = "high";
          };
          type = "registry";
        };
        github-copilot-cli = {
          type = "registry";
        };
      };
      middle_click_paste = false;
      redact_private_values = true;
      wrap_guides = [
        80
        120
      ];
      theme = {
        mode = "dark";
        dark = "Ayu Dark";
        light = "One Light";
      };
      vim_mode = true;
      title_bar = {
        show_sign_in = false;
      };
      scroll_sensitivity = 2;
      tab_bar = {
        show_nav_history_buttons = false;
      };
      collaboration_panel = {
        button = false;
      };
      buffer_font_features = {
        calt = false;
      };
      telemetry = {
        diagnostics = false;
        metrics = false;
      };
      agent = {
        dock = "right";
        threads_sidebar = {
          position = "right";
        };
      };
      project_panel = {
        dock = "left";
      };
      outline_panel = {
        dock = "left";
      };
      languages = {
        JavaScript = {
          format_on_save = "off";
        };
        TypeScript = {
          format_on_save = "off";
        };
        TSX = {
          format_on_save = "off";
        };
      };
    };
  };
}
