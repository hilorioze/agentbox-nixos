{config, ...}: {
  sops = {
    secrets."credentials/github/token" = {};

    templates."apps/gh/hosts.yml" = {
      content = ''
        github.com:
          user: hilorioze

          users:
            hilorioze:
              oauth_token: ${config.sops.placeholder."credentials/github/token"}
      '';

      path = "${config.xdg.configHome}/gh/hosts.yml";
    };
  };

  programs.gh = {
    enable = true;

    gitCredentialHelper.enable = false;
  };
}
