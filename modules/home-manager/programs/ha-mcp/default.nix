# ha-mcp (Home Assistant MCP server) for Claude Desktop, stdio.
# URL and token come from sops; writes need approval in chat.
{ config, lib, pkgs, ... }:
let
  secrets = config.sops.secrets;

  # Always off, even when writes are allowed.
  disabledTools = [
    "ha_restart"
    "ha_reload_core"
    "ha_manage_updates"
    "ha_manage_hacs"
    "ha_dev_manage_server"
    "ha_dev_manage_settings"
    "ha_manage_radio"
    "ha_remove_device"
    "ha_remove_entity"
    "ha_remove_helpers_integrations"
    "ha_remove_area_or_floor"
    "ha_write_file"
    "ha_delete_file"
    "ha_config_set_yaml"
    "ha_bulk_control"
    "ha_set_integration"
    "ha_config_set_dashboard_resource"
  ];

  ha-mcp-claude = pkgs.writeShellScriptBin "ha-mcp-claude" ''
    export HOMEASSISTANT_URL="$(< ${secrets.ha_mcp_url.path})"
    export HOMEASSISTANT_TOKEN="$(< ${secrets.ha_mcp_token.path})"
    export READ_ONLY_MODE=false
    export BACKUP_READ_ONLY=true
    export REDACT_SECRETS=true
    export DISABLED_TOOLS="${lib.concatStringsSep "," disabledTools}"
    export UV_PYTHON="${pkgs.python313}/bin/python3"
    export UV_PYTHON_DOWNLOADS=never
    exec ${pkgs.uv}/bin/uvx ha-mcp@9.1.2 "$@"
  '';
in
{
  sops.secrets.ha_mcp_url = { };
  sops.secrets.ha_mcp_token = { };

  home.packages = [ ha-mcp-claude ];
}
