# Script de Búsqueda de Datos de Contacto - Policía Local de Quintana de la Serena

## Descripción
Este script busca y recupera los datos de contacto y las personas de referencia de la Policía Local de Quintana de la Serena. Está disponible en dos versiones:

### Versión Windows (.NET)
- Tecnología: C# .NET
- Plataforma: Windows
- Ejecutable: `dotnet run` o compilado como aplicación Windows

### Versión Linux (Java)
- Tecnología: Java
- Plataforma: Linux/Mac
- Requisito: Java 21 o superior

## Funcionalidades
- Búsqueda en la página oficial de la Policía Local de Quintana de la Serena
- Extracción de dirección, teléfono, email y horario
- Búsqueda de personas de referencia (inspectores, oficiales)
- Búsqueda alternativa usando motores de búsqueda
- Guardado de resultados en formato JSON

## Instalación y Uso

### Versión Windows (.NET)
1. Asegúrate de tener .NET 10 instalado
2. Ejecuta: `dotnet run` o ejecuta el archivo compilado
3. Los resultados se guardarán en `contacto_policia_quintana_de_la_serena.json`

### Versión Linux (Java)
1. Asegúrate de tener Java 21 instalado
2. Ejecuta: `mvn exec:java` o ejecuta el JAR compilado
3. Los resultados se guardarán en `contacto_policia_quintana_de_la_serena.json`

## Datos de Contacto de la Policía Local de Quintana de la Serena
- **Teléfono principal**: +34 924 777 322
- **Email**: —
- **Dirección**: Plaza de España, Quintana de la Serena (Quintana de la Serena)
- **Horario**: Urgencias: 092 / 112
- **Personas de referencia con nombre**: ninguna publicada en la fuente oficial consultada (sin datos inventados).
- **Fuente**: https://quintanadelaserena.org/telefonos

## Salida del Script
El script genera un archivo `contacto_policia_quintana_de_la_serena.json` con la estructura:
```json
{
  "source": "URL o origen de los datos",
  "address": "Dirección de la policía",
  "phone": "Número de teléfono",
  "email": "Dirección de email",
  "schedule": "Horario de atención",
  "references": [
    {"name": "Nombre", "role": "Rol", "phone": "Teléfono"}
  ]
}
```

## Limitaciones
- La página web oficial puede tener cambios en su estructura
- El script incluye como respaldo los datos verificados publicados en la fuente oficial (sin datos inventados)
- Se recomienda verificar la información con fuentes oficiales

## Pruebas

```bash
./probar-todo.sh            # datos + Java + .NET (local y GitHub Actions)
./probar-todo.sh datos-java # datos + Java (GitLab CI, sin .NET)
```

## Espejo GitHub ⇄ GitLab y descargas

- GitHub: https://github.com/BENDER35/paginas-amarillas-policia-local-quintana-de-la-serena
- GitLab: https://gitlab.com/BENDER_5000/paginas-amarillas-policia-local-quintana-de-la-serena
- Espejo bidireccional, secretos y verificación: [docs/MIRROR.md](docs/MIRROR.md)
- ZIP de cada versión en las releases de GitHub (`paginas-amarillas-policia-local-quintana-de-la-serena-vX.Y.Z.zip`): jar de Java, .exe de Windows, datos y docs en 4 idiomas.

<!-- PLATAFORMAS:INICIO -->
## Plataformas: Windows · Android (APK) · Termux y espejo GitHub <-> GitLab

| Plataforma | Versión en este repo | Uso |
|---|---|---|
| Linux | Programa principal del repo (`probar-todo.sh`) | Ejecuta el programa como indica el README principal |
| Windows | `windows/paginas-amarillas-policia-local-quintana-de-la-serena.cmd` / `windows/paginas-amarillas-policia-local-quintana-de-la-serena.ps1`, o el proyecto .NET: `dotnet/dotnet.csproj` | `powershell -ExecutionPolicy Bypass -File windows\paginas-amarillas-policia-local-quintana-de-la-serena.ps1 --list` · `windows\paginas-amarillas-policia-local-quintana-de-la-serena.cmd` |
| Android (APK) | `android/paginas-amarillas-policia-local-quintana-de-la-serena.apk` (WebView + puente a Termux) | Instala el APK y pulsa «Ejecutar en Termux» (requiere Termux de F-Droid) |
| Termux | `termux/paginas-amarillas-policia-local-quintana-de-la-serena.sh` | `bash termux/paginas-amarillas-policia-local-quintana-de-la-serena.sh --install` · `bash termux/paginas-amarillas-policia-local-quintana-de-la-serena.sh --list` · `bash termux/paginas-amarillas-policia-local-quintana-de-la-serena.sh --run 1` |

- **Espejo bidireccional automático:** GitHub: https://github.com/BENDER35/paginas-amarillas-policia-local-quintana-de-la-serena · GitLab: https://gitlab.com/BENDER_5000/paginas-amarillas-policia-local-quintana-de-la-serena
- GitLab → GitHub: *push mirror* nativo de GitLab (Settings → Repository → Mirroring) + respaldo `mirror-pull-gitlab.yml`.
- GitHub → GitLab: workflow `mirror-to-gitlab.yml` + `scripts/mirror.sh --to gitlab` (sin `--force`; si diverge, avisa).
- Verificar sin escribir: `bash scripts/mirror.sh --to gitlab --verify` y `bash scripts/mirror.sh --to github --verify`.
- Detalle completo y comandos de compilación: [`PLATAFORMAS.md`](PLATAFORMAS.md).
<!-- PLATAFORMAS:FIN -->
