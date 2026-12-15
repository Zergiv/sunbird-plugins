# Zergiv Plugins

> Un catálogo de plugins para Sunbird. Agrega el repositorio una sola vez y las actualizaciones estarán disponibles automáticamente.

## Instalación

### Recomendado: agregar el repositorio

| Paso | Acción |
| --- | --- |
| 1 | Abre **Configuración → Sunbird → Catálogo de plugins**. |
| 2 | Selecciona **Agregar repositorio**. |
| 3 | Ingresa `Zergiv/sunbird-plugins` y confirma. |
| 4 | Instala **copy-user-urls** o **quick-mention** desde el catálogo. |

Las nuevas versiones aparecen al seleccionar **Actualizar** o cuando Sunbird comprueba si hay actualizaciones.

### Instalación manual

También puedes instalar cada plugin mediante su archivo individual:

| Plugin | Archivo |
| --- | --- |
| **copy-user-urls** | [Descargar copy-user-urls.wasm](https://raw.githubusercontent.com/Zergiv/sunbird-plugins/main/plugins/copy-user-urls/copy-user-urls.wasm) |
| **quick-mention** | [Descargar quick-mention.wasm](https://raw.githubusercontent.com/Zergiv/sunbird-plugins/main/plugins/quick-mention/quick-mention.wasm) |

> [!IMPORTANT]
> Las instalaciones manuales no reciben actualizaciones automáticas. Para mantenerlos actualizados, utiliza el catálogo del repositorio.

## Plugins disponibles

<table>
<tr>
<td width="50%" valign="top">

### copy-user-urls

Agrega opciones rápidas para copiar enlaces directos a usuarios y autores.

- **Copiar URL de usuario** en el menú de perfil.
- **Copiar URL del autor** en el menú de mensajes.
- Genera enlaces con el formato `https://discord.com/users/<id>`.

**Origen:** Port de [CopyUserURLs](https://github.com/Vendicated/Vencord/tree/main/src/plugins/copyUserURLs), creado por castdrian.

</td>
<td width="50%" valign="top">

### quick-mention

Agrega una acción práctica para mencionar a alguien sin escribir su identificador.

- **Quick Mention** aparece en el menú de mensajes.
- Inserta automáticamente `<@id>` en el cuadro de texto.

**Origen:** Port de [QuickMention](https://github.com/Vencicated/Vencord/tree/main/src/plugins/quickMention), creado por kemo.

</td>
</tr>
</table>
