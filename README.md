# Zergiv plugins

Este repositorio contiene plugins para Sunbird. Puedes agregarlo como catálogo para instalarlos y consultar futuras versiones desde Sunbird.

## Instalación

### Desde el catálogo

| Paso | Acción |
| --- | --- |
| 1 | Abre **Configuración → Sunbird → Catálogo de plugins**. |
| 2 | Selecciona **Agregar repositorio**. |
| 3 | Introduce `Zergiv/sunbird-plugins` y confirma. |
| 4 | Instala **copy-user-urls** o **quick-mention**. |

Selecciona **Actualizar** en el catálogo para comprobar nuevas versiones.

### Instalación manual

| Plugin | Archivo |
| --- | --- |
| **copy-user-urls** | [copy-user-urls.wasm](https://raw.githubusercontent.com/Zergiv/sunbird-plugins/main/plugins/copy-user-urls/copy-user-urls.wasm) |
| **quick-mention** | [quick-mention.wasm](https://raw.githubusercontent.com/Zergiv/sunbird-plugins/main/plugins/quick-mention/quick-mention.wasm) |

> [!NOTE]
> La instalación manual no permite actualizaciones automáticas. Usa el catálogo del repositorio si quieres recibir las nuevas versiones.

## Plugins

<table>
<tr>
<td width="50%" valign="top">

### copy-user-urls

Añade acciones para copiar enlaces de usuarios y autores.

- **Copiar URL de usuario** en el menú de perfil.
- **Copiar URL del autor** en el menú de mensajes.
- Copia `https://discord.com/users/<id>`.

Port de [CopyUserURLs](https://github.com/Vendicated/Vencord/tree/main/src/plugins/copyUserURLs), creado por castdrian.

</td>
<td width="50%" valign="top">

### quick-mention

Añade una acción para mencionar rápidamente a otra persona.

- **Quick Mention** aparece en el menú de mensajes.
- Inserta `<@id>` en el cuadro de texto.

Port de [QuickMention](https://github.com/Vendicated/Vencord/tree/main/src/plugins/quickMention), creado por kemo.

</td>
</tr>
</table>
