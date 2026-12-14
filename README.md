# Zergiv2 plugins

A Sunbird catalog. Add it once and plugins update on their own.

## Install

### Repository

1. Open **Settings → Sunbird → Plugin Catalog**.
2. Press **+ Repository**.
3. Type `Zergiv/sunbird-plugins` and confirm.
4. Install **copy-user-urls**.

New versions show up when you press **Refresh** and when Sunbird checks for updates.

### Manual

Open **Install Plugin from URL** and paste:

https://raw.githubusercontent.com/Zergiv/sunbird-plugins/main/plugins/copy-user-urls/copy-user-urls.wasm

That install does not update later. Use the repository for that.

**copy-user-urls** adds **Copy User URL** to a person's menu and **Copy author URL** to a message menu. It copies `https://discord.com/users/<id>`.

Port of [CopyUserURLs](https://github.com/Vendicated/Vencord/tree/main/src/plugins/copyUserURLs) by castdrian.
