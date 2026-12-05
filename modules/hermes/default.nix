{ hermes-agent }:
{ pkgs, config, ... }:
{
  imports = [ hermes-agent.homeManagerModules.default ];
  programs.hermes-agent = {
    enable = true; # the hermes CLI on your PATH
    desktop.enable = false; # the Electron application and a launcher
  };
  services.hermes-agent = {
    enable = true;
    gateway.enable = true;
    settings = {
      model = {
        default = "gpt-6.2-sol-900k";
        provider = "openai-codex";
      };
      agent.reasoning_effort = "medium";
    };
    environmentFiles = [ config.sops.secrets."hermes/env".path ];
  };
  sops.secrets."hermes/env" = {
    key = "hermes/env";
  };
}
