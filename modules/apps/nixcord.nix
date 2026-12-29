{ inputs, ... }: {
  hjem = {
    extraModules = [ inputs.nixcord.hjemModules.nixcord ];
    users.bezydeynost.programs.nixcord = {
      enable = true;
      discord.phoenix = {
        enable = true;
        clientMod = "sunbird";
      };
      config.plugins.sunbird = {
        call-timer.enable = true;
        clear-urls.enable = true;
        fakenitro.enable = true;
        game-activity-toggle.enable = true;
        gif-provider-switcher.enable = true;
        message-logger.enable = true;
        font-changer.enable = true;
        favorite-anything.enable = true;
        no-blocked-messages.enable = true;
        no-f1.enable = true;
        platform-indicators.enable = true;
        relationship-notifier.enable = true;
        valid-user.enable = true;
      };
    };
  };
}
