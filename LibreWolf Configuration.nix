# This is a custom LibreWolf configuration for NixOS. Put this in configuration.nix in the group after "{config, pkgs, ...}:"

# Installing custom LibreWolf configuration
programs.firefox = {
enable = true;
package = pkgs.librewolf;

# Custom policies
policies = {
    DisableTelemetry = true;
    DisableFirefoxStudies = true;
    Preferences = {

    # Custom privacy policies
    "cookiebanners.service.mode.privateBrowsing" = 2; # Block cookie banners in private browsing
    "cookiebanners.service.mode" = 2; # Block cookie banners
    "privacy.donottrackheader.enabled" = true;
    "privacy.fingerprintingProtection" = true;
    "privacy.resistFingerprinting" = true;
    "privacy.trackingprotection.emailtracking.enabled" = true;
    "privacy.trackingprotection.enabled" = true;
    "privacy.trackingprotection.fingerprinting.enabled" = true;
    "privacy.trackingprotection.socialtracking.enabled" = true;
    };

    # Custom extension installations
    ExtensionSettings = {

    # uBlock Origin
    "uBlock0@raymondhill.net" = {
        install_url = "https://addons.mozilla.org/firefox/downloads/latest/ublock-origin/latest.xpi";
        installation_mode = "force_installed";
        default_area = "navbar";
    };

    # Save Image As Type
    "SaveImageAsType@d7om.dev" = {
        install_url = "https://addons.mozilla.org/firefox/downloads/file/5177064/siat-20.3.2.xpi";
        installation_mode = "force_installed";
        default_area = "menupanel";
    };

    # Dark Reader
    "addon@darkreader.org" = {
        install_url = "https://addons.mozilla.org/firefox/downloads/file/5216111/darkreader-4.9.135.xpi";
        installation_mode = "force_installed";
        default_area = "navbar";
    };

    # ClearURLs
    "{74145f27-f039-47ce-a470-a662b129930a}" = {
        install_url = "https://addons.mozilla.org/firefox/downloads/file/5286652/clearurls-1.28.0.xpi";
        installation_mode = "force_installed";
        default_area = "navbar";
    };

    # Auto Tab Discard
    "{c2c003ee-bd69-42a2-b0e9-6f34222cb046}" = {
        install_url = "https://addons.mozilla.org/firefox/downloads/file/5111461/auto_tab_discard-0.7.7.xpi";
        installation_mode = "force_installed";
        default_area = "navbar";
    };

    # Return Youtube Dislike
    "{762f9885-5a13-4abd-9c77-433dcd38b8fd}" = {
        install_url = "https://addons.mozilla.org/firefox/downloads/file/5222672/return_youtube_dislikes-4.1.7.xpi";
        installation_mode = "normal_installed";
        default_area = "menupanel";
    };

    # Strongest Hoshiyomi's Theme (Hoshimachi Suisei Starry theme)
    "{86923c3b-9df5-45b6-a615-11df81365aaf}" = {
        install_url = "https://addons.mozilla.org/firefox/downloads/file/4586653/hoshimachi_suisei_starry_theme-1.0.xpi";
        installation_mode = "normal_installed";
    };
    };
};
};

environment.etc."firefox/policies/policies.json".target = "librewolf/policies/policies.json";
