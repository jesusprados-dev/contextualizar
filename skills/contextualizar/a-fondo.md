# Repaso a fondo de un documento

Para un `.md` que ha crecido a base de añadir: reglas con su corrección en otro apartado, historia mezclada con lo
vigente, cosas repetidas de otros documentos. Se **lee entero, se contrasta y se reescribe solo con lo vigente**.

Sirve para cualquier documento del proyecto (reglas, diseño, guía, README, notas). Gasta muchos tokens: **un documento
cada vez**, y solo porque el usuario lo ha pedido. Las reglas del proyecto siguen mandando.

## 1. Qué documento

- **Con archivo**: ese. Si hay varios con el mismo nombre, pregunta cuál. Si pide varios, hazlos de uno en uno.
- **Sin archivo**: pasa el diagnóstico (punto 3 de `SKILL.md`), propón el que más lo necesite con su motivo en una línea y **espera
  su respuesta** antes de leerlo.
- Si el proyecto lo marca como histórico o cerrado, dilo y no sigas.
- Si cabe en una pasada normal (corto y sin correcciones acumuladas), dilo: no hace falta el repaso a fondo.

## 2. Leer y contrastar (sin escribir nada)

1. Lee el documento **entero**. De los demás, solo lo necesario: busca con `grep` y abre el trozo.
2. Busca **quién lo cita**, por nombre de archivo y por sección (`grep` en todo el proyecto): habrá que cambiar esas citas.
3. Haz la lista de **contradicciones**: dentro del documento y con los demás. De cada una, mira cuál vale, en este orden:
   - la que tenga una decisión posterior, con fecha o autor;
   - lo que hace de verdad el proyecto: el código, la configuración, los datos. Comprueba también lo que el documento da por
     existente y nadie contradice: puede que no exista;
   - si nada lo aclara, es una **pregunta para el usuario**. No la resuelvas a ojo.
4. Decide qué hacer con cada parte: **se queda** · **se junta** con otra · **se mueve** al documento que le toca · **sale**
   porque ya está en otro sitio. Antes de dar algo por repetido, **comprueba que de verdad está** en el otro sitio: que trate
   del mismo tema no basta.

## 3. Enseñar y parar

Enseña esto y **espera respuesta**. No escribas antes ningún archivo:

1. El **índice nuevo**, con una línea por apartado, y qué sale o se mueve.
2. Las **contradicciones resueltas**, en una tabla: qué decía cada sitio, cuál vale y por qué.
3. Las **preguntas**, numeradas, con tu propuesta para que baste con un «sí». Solo lo que no hayas podido resolver.

## 4. Reescribir

1. **Conserva el texto anterior íntegro.** Si el proyecto tiene una carpeta de histórico, una copia allí con la fecha en el
   nombre, un aviso arriba («no se actualiza; manda el nuevo») y sus enlaces relativos ajustados. Si no la tiene y hay
   git, basta el historial: comprueba que la última versión está en un commit antes de tocarla. Sin git ni carpeta, deja
   una copia al lado.
2. Escribe el nuevo: **cada regla una vez**, por temas, con su fecha y su origen si el texto anterior los daba. Sin «antes
   decía»: eso queda en la copia. No añadas reglas que no estuvieran: lo que hayas deducido va como pregunta.
3. Lo que siga abierto va al sitio que el proyecto destina a lo pendiente.
4. Cambia las citas de los documentos **vivos**. Si lo citan por sección documentos que no se reescriben, pon al principio del
   nuevo una tabla corta **«antes → ahora»**.

## 5. Comprobar

- **Nada perdido**: recorre el texto anterior apartado por apartado y confirma que cada regla vigente está en el nuevo o
  en el sitio al que se movió. Las tablas y listas largas que no cambian se copian tal cual, no se reescriben.
- **Enlaces y citas**: todos los enlaces a archivos existen, y cada cita a una sección apunta a una que existe.
- **Punto de entrada**: si el `CLAUDE.md` o el índice describían el documento, que la descripción siga siendo cierta.

Después, cierra como el punto 6 de `SKILL.md`. En el informe añade el tamaño de antes y de ahora, dónde está el texto
anterior y cualquier cosa que el documento afirmara y **no fuera verdad**.
