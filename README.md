# Sunbird Plugins

This repository provides a plugin catalog for Sunbird. Add the repository once to browse and install plugins from Sunbird.

## Install the catalog

1. Open **Settings**, then **Sunbird**, and select **Plugin Catalog**.
2. Select **+ Repository**.
3. Enter `Zergiv/sunbird-plugins`.
4. Confirm and select a plugin to install.

Sunbird checks the catalog for updates. Select **Refresh** in the Plugin Catalog page to check immediately.

## Available plugins

| Plugin | Version | Description |
| --- | --- | --- |
| [copy-user-urls](plugins/copy-user-urls) | 1.0.1 | Adds Copy User URL to user and message menus. |
| [quick-mention](plugins/quick-mention) | 1.0.0 | Adds Quick Mention to the message menu. |

### Copy User URLs

Adds **Copy User URL** to a user's context menu and **Copy author URL** to a message context menu. It copies `https://discord.com/users/<id>`.

This plugin is based on [CopyUserURLs](https://github.com/Vendicated/Vencord/tree/main/src/plugins/copyUserURLs) by castdrian.

### Quick Mention

Adds **Quick Mention** to a message context menu. Selecting it inserts `<@id>` into the message box.

This plugin is based on [QuickMention](https://github.com/Vendicated/Vencord/tree/main/src/plugins/quickMention) by kemo.

## Install a plugin manually

Open **Install Plugin from URL** and paste the URL for one plugin:

- [copy-user-urls 1.0.1](https://raw.githubusercontent.com/Zergiv/sunbird-plugins/main/plugins/copy-user-urls/copy-user-urls.wasm)
- [quick-mention 1.0.0](https://raw.githubusercontent.com/Zergiv/sunbird-plugins/main/plugins/quick-mention/quick-mention.wasm)

Manual installations do not receive updates from the catalog. To receive update notifications and version changes, install plugins through the repository.

## Build the catalog

The build script compiles all plugins and generates `dist/external.json`.

```powershell
.\build.ps1
```

Versioned WebAssembly files and the catalog index are written to `dist/`.
