# contextualizar

**Una skill de Claude Code que deja la documentación del proyecto lista para una conversación nueva.**

[English](README.md)

Lanza `/contextualizar` al cerrar una versión o un tema, o antes de abrir una conversación nueva. Claude comprueba que los markdown del proyecto están al día, sin contradicciones y sin relleno, corrige lo que esté mal y te dice dónde estáis y qué toca después, para que una conversación que no sabe nada de esta pueda retomar el trabajo en frío.

## La idea: una sola fuente de verdad

Claude Code puede guardar lo que sabe de un proyecto en dos sitios: los documentos del propio proyecto (`CLAUDE.md` y los demás `.md`) y una memoria automática que escribe por su cuenta, fuera del proyecto. Con dos sitios, tarde o temprano dicen cosas distintas y solo uno está al día. Esta skill trabaja con una sola fuente de verdad: **los documentos**.

| | Memoria automática | Documentos del proyecto |
|---|---|---|
| Dónde vive | Fuera del proyecto, solo en este equipo | Dentro del proyecto |
| Quién la escribe | Claude, cuando le parece | Tú o Claude, a propósito |
| Se revisa | Casi nunca: no se ve | Sí: se leen y se corrigen |
| Viaja con el proyecto (git, otro equipo, otra persona) | No; si mueves la carpeta, se pierde | Sí |
| Se carga en cada conversación | Sí mientras esté activa, aunque esté desfasada | Sí |

La primera vez que se usa en un proyecto con memoria automática, lo explica y te deja elegir: seguir como estás, pasar lo útil a los documentos y borrar la memoria, o además apagar la memoria automática en todo el equipo (lo recomendado). Si eliges mantenerla, lo anota en el `CLAUDE.md` y no vuelve a preguntar.

## Qué hace

1. **Lee primero las reglas del proyecto:** el `CLAUDE.md` y lo que este cite, además de `CLAUDE.local.md`, los `CLAUDE.md` de las subcarpetas y `.claude/rules/`. Si chocan con la skill, ganan las del proyecto.
2. **Reúne lo que cambió:** de la conversación y, si hay repo, de `git status` y `git log`. Si la conversación se compactó, se apoya más en git y en las fechas de los archivos.
3. **Comprueba** que cada cambio está escrito en su documento con fecha absoluta; que ningún documento contradice a otro en estados, versiones, fechas, cifras, nombres o rutas; que lo pendiente está en un solo sitio; que los enlaces y las citas a secciones existen; que el punto de entrada basta para retomar; y que no hay secretos en documentos que se suben.
4. **Corrige y recorta** sin perder información: un hecho, un sitio. El `CLAUDE.md` se carga entero cada vez, así que queda como resumen y el detalle pasa a documentos enlazados.
5. **Se ocupa de la memoria automática** como se explica arriba.
6. **Cierra:** hace commit solo de los archivos de documentación que tocó (nunca `git add -A`), no hace `push` sin tu permiso y termina con un informe corto: qué se corrigió, qué tienes que decidir y por dónde empezar la próxima vez.

## Instalación

Con la [CLI de skills](https://github.com/vercel-labs/skills), para todos tus proyectos:

```
npx skills add jesusprados-dev/contextualizar -g
```

O a mano: copia `skills/contextualizar/` en `~/.claude/skills/` (todos los proyectos) o en el `.claude/skills/` de tu proyecto.

## Uso

En Claude Code:

```
/contextualizar
/contextualizar v1.2
```

El argumento, opcional, es la versión o el tema que cierras. La skill solo se lanza cuando la llamas: Claude nunca la arranca por su cuenta.

**Idioma:** la skill está escrita en español, pero Claude te habla en tu idioma y escribe en los documentos en el idioma que ya usan.

## Licencia

[MIT](LICENSE)
