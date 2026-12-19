---
name: contextualizar
description: Repaso de coherencia de la documentación del proyecto al cerrar una versión o un tema, o antes de abrir una conversación nueva. Comprueba que los markdown y la información del proyecto están actualizados, optimizados y sin incongruencias, y deja todo listo para retomar el trabajo en frío. Con «a-fondo archivo.md», relee un documento entero y lo reescribe solo con lo vigente.
disable-model-invocation: true
argument-hint: "[versión o tema que se cierra] | a-fondo (o deep) [archivo.md]"
---

# Contextualizar: dejar el proyecto listo para una conversación nueva

Analiza y confirma que los archivos markdown y la información del proyecto están **actualizados, optimizados y sin
incongruencias**, y que todo está preparado **como si se fuese a abrir una conversación nueva** que no sabe nada de
esta.

Argumentos: $ARGUMENTS

- **Si empiezan por `a-fondo` o `deep`**, o piden lo mismo con otras palabras («profundamente», «en profundidad», «in depth»…): lee `${CLAUDE_SKILL_DIR}/a-fondo.md` y
  sigue ese archivo en lugar de los puntos 2 a 5. El punto 1 y el idioma valen igual.
- **Si no**, son el tema o la versión que se cierra (pueden ir vacíos): sigue con lo de abajo y no abras `a-fondo.md`.

**Idioma:** esta skill está escrita en español, pero habla con el usuario en su idioma (el de sus mensajes) y escribe
en los documentos en el idioma que ya usan. Traduce también la explicación y la tabla del paso 5.

## 1. Las reglas del proyecto mandan

Antes de tocar nada, lee las reglas de documentación del proyecto (su `CLAUDE.md` y lo que este remita: qué va en
cada documento, qué se hace al cerrar una versión, qué no se reescribe, qué no sale del repo). **Si chocan con algo
de esta skill, ganan las del proyecto.** La fuente de verdad son los documentos del proyecto: no guardes hechos en la
memoria automática.

Además del `CLAUDE.md` principal, revisa los otros archivos de contexto que se cargan solos, si los hay:
`CLAUDE.local.md`, los `CLAUDE.md` de las subcarpetas y `.claude/rules/`. Cuentan como documentación del proyecto y
pueden contradecir al principal.

## 2. Qué cambió

Reúne todo lo que se ha hecho o decidido **en esta conversación** (código, servidor, decisiones del usuario,
descartes, cosas probadas). Si la carpeta es un repo git, mira además `git status` y `git log` desde la última
actualización de los documentos; si no lo es, usa la conversación y las fechas de modificación de los archivos. Esa
es la lista de lo que tiene que estar escrito.

Si la conversación se compactó (empieza con un resumen de lo anterior), ese resumen pierde detalles: no lo des por
completo y apóyate más en git y en las fechas de los archivos para reconstruir la lista.

Si el proyecto no tiene reglas propias de documentación (ni `CLAUDE.md` ni nada parecido), trabaja con los `.md` que
haya y, al final, propón en una línea crear un `CLAUDE.md` mínimo que sirva de punto de entrada.

## 3. Comprobar

- **Cobertura**: cada cosa de la lista del punto 2 está escrita **en el documento que le toca** según las reglas, con
  su fecha absoluta (nunca «hoy» o «ayer»).
- **Incongruencias entre documentos**: estados, versiones, fechas, cifras, nombres, rutas y decisiones que digan cosas
  distintas en sitios distintos. Busca con `grep` los términos de lo que cambió (lo que se cerró, se descartó o se
  renombró) para cazar las menciones viejas que quedaron sueltas.
- **El código, solo en lo que cambió**: si el proyecto tiene código y en la lista del punto 2 hay reglas o comportamientos, comprueba
  que el documento dice lo que el código hace. Busca el sitio concreto con `grep`; no audites el resto.
- **Lo pendiente**: solo en el sitio que el proyecto destina a ello, en orden y con sus dependencias; nada cerrado
  sigue marcado como abierto, ni al revés.
- **Referencias**: los enlaces a archivos y las citas a secciones (§, títulos) existen y apuntan a lo que dicen.
- **Punto de entrada**: el resumen de arranque del proyecto (p. ej. la primera sección o el índice de `CLAUDE.md`) dice dónde
  estamos y qué es lo siguiente, y basta para retomar sin esta conversación.
- **Secretos**: ningún documento que vaya a versionarse o subirse lleva claves, tokens, contraseñas ni datos
  personales que no deban salir del equipo. Si los encuentras, quítalos y avisa en el informe.

### Diagnóstico: qué documentos se están inflando

Lo de arriba solo mira lo que cambió, y un documento puede ir empeorando sin que ningún cambio lo delate. Pásale esto
al proyecto, que **cuenta sin leer** los archivos:

```
bash "${CLAUDE_SKILL_DIR}/scripts/diagnostico.sh" . <lo histórico o cerrado>
```

Detrás del punto van las carpetas y archivos que el proyecto no reescribe (histórico, versiones cerradas, `CHANGELOG.md`…), uno a
uno y entre comillas; si no, tapan a los vivos. Da el tamaño, cuánto ha crecido en 90 días, las marcas de corrección (`↻`, tachados) y las palabras que las delatan. Si no se
puede ejecutar, cuenta tú lo mismo con lo que haya.

- Es un **aviso, no un veredicto**. Compara los documentos entre sí: el que destaca en marcas tiene reglas corregidas
  encima de otras. Uno grande y sin marcas puede estar bien, o repetir lo que ya dicen otros.
- **No los abras ni los reescribas por esto.** Si alguno destaca, dilo en el informe y propón `/contextualizar a-fondo
  <archivo>`. Si ninguno destaca, no lo comentes.

## 4. Corregir y optimizar

- Corrige directamente lo que esté mal o desactualizado, sin pedir permiso para cada edición.
- **Corrige en el sitio.** Si una regla cambia, la nueva **sustituye** a la vieja donde estaba, con su fecha: ni un «rectificado»
  debajo ni la corrección en otro apartado. Lo que decía antes queda en git o en el histórico del proyecto; sin ninguno
  de los dos, guárdalo en un documento aparte. Si el porqué del cambio sirve para no repetir el error, una frase.
- Optimiza sin perder información: quita duplicados (un hecho, un sitio; los demás enlazan), recorta lo que haya
  crecido de más y mueve el detalle cerrado a donde las reglas digan.
- El `CLAUDE.md` se carga entero en cada conversación: que quede como resumen y punto de entrada. El detalle que no
  hace falta siempre va a otros documentos, enlazados desde él con una línea que diga cuándo leerlos.
- **No reescribas** lo que el proyecto marca como histórico o cerrado.
- **Pregunta** solo cuando una incongruencia necesite una decisión del usuario (dos documentos dicen cosas distintas
  y no se puede saber cuál es la buena).

## 5. Memoria automática

Claude Code puede guardar por su cuenta recuerdos de cada proyecto en `~/.claude/projects/<ruta>/memory/` (`<ruta>`
es la ruta absoluta del proyecto con todo lo que no es letra ni número cambiado por guiones; si no aparece, busca
una carpeta de nombre parecido, por si el proyecto se movió o se renombró). Esta skill no los toma como fuente de
verdad.

**Si no hay carpeta, o no tiene recuerdos:** sigue sin comentarlo.

**Si el `CLAUDE.md` del proyecto ya anota que el usuario decidió mantener la memoria:** no vuelvas a preguntar.
Solo revisa que ningún recuerdo contradiga los documentos; si alguno lo hace, corrige el documento o avisa en el
informe.

**Si hay recuerdos y no hay decisión anotada** (lo normal la primera vez en un proyecto):

1. Mira si la memoria automática está activa: `autoMemoryEnabled` en `~/.claude/settings.json` y en el
   `.claude/settings.json` o `.claude/settings.local.json` del proyecto. Si no aparece en ninguno, está activa.
2. Lee los recuerdos y prepara, sin tocar nada aún, qué pasaría a qué documento y qué se descartaría (por estar ya
   escrito, pasado o contradecir los documentos).
3. Explícalo en pocas líneas para que lo entienda cualquiera, con esta idea y esta tabla:

   > Este proyecto tiene dos sitios donde se guarda lo que Claude sabe de él: los documentos del proyecto (los `.md`)
   > y una memoria automática que Claude Code escribe por su cuenta fuera del proyecto. Con dos sitios, tarde o
   > temprano dicen cosas distintas y solo uno está al día. Esta skill trabaja con una sola fuente de verdad: los
   > documentos.

   | | Memoria automática | Documentos del proyecto |
   |---|---|---|
   | Dónde vive | Fuera del proyecto, solo en este equipo | Dentro del proyecto |
   | Quién la escribe | Claude, cuando le parece | Tú o Claude, a propósito |
   | Se revisa | Casi nunca: no se ve | Sí: se leen y se corrigen |
   | Viaja con el proyecto (git, otro equipo, otra persona) | No; y si mueves la carpeta, se pierde | Sí |
   | Se carga en cada conversación | Sí mientras esté activa, aunque esté desfasada | Sí |

   Añade la lista del paso 2 (cuántos recuerdos, cuáles pasarían a qué documento y cuáles se descartarían).
4. Pregunta qué hacer, con estas opciones (usa la herramienta de preguntas si la hay):
   - **Seguir como está**: no se toca la memoria. Anota en el `CLAUDE.md` del proyecto (o en su documento de entrada), con la
     fecha, que el usuario
     decidió mantenerla, para no volver a preguntar.
   - **Pasar a los documentos y borrar la memoria de este proyecto**: lleva lo útil a los documentos según el paso 2 y
     borra los recuerdos y su `MEMORY.md`.
   - **Lo anterior y, además, apagar la memoria automática en todo el equipo** (recomendado, para que no vuelva a
     llenarse): además, pon `"autoMemoryEnabled": false` en `~/.claude/settings.json` sin tocar el resto del archivo,
     y comprueba que sigue siendo JSON válido. Afecta a todos los proyectos de este equipo; se deshace quitando esa
     línea. Si ya estaba apagada, no ofrezcas esta opción.
5. Haz lo elegido y dilo en el informe. Elegir una de las dos últimas opciones cuenta como permiso para borrar lo que
   enseñaste en el paso 3: no vuelvas a preguntar por cada recuerdo.

## 6. Cerrar

- **Con git**: haz **commit** de los cambios de documentación siguiendo las convenciones del repo (mensaje, sin
  marcas que el proyecto prohíba). Añade **solo los archivos de documentación que has tocado**, uno a uno (nunca
  `git add -A` ni `git add .`): si hay cambios de código a medias, se quedan fuera del commit. **No hagas `push` ni despliegues** sin el OK del usuario, salvo que te lo haya
  pedido ya. **Sin git**: no hay commit; los cambios quedan guardados en los archivos, y no inicialices un repo por tu
  cuenta.
- Termina con un informe corto:
  1. **Qué se corrigió**, archivo por archivo, en una línea cada uno.
  2. **Qué queda por decidir** (si algo), con la pregunta concreta.
  3. **Qué documento conviene repasar a fondo** (solo si alguno destaca), en una línea: sus cifras y la orden para hacerlo.
  4. **Para la conversación nueva**: dónde estamos en una frase, lo siguiente que toca y qué leer primero.
