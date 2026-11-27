# Uso de la IA en las prácticas SQL

**Código:** SQL-T4-4827

| Campo | Detalle |
|---|---|
| **Mensajes míos** | 14 antes de este prompt (15 contando este); 2 son solo capturas, sin texto |
| **Primer mensaje** | "que estoy haciendo mal (base) lelarivero@Lelas-MacBook-Air mariela-cv % mv ~/Downloads/bbdd/moviebig.db data/ mv ~/Downloads/bbdd/world.db data/ mv" |
| **Último mensaje** | "como puedo recuperar un ejercicio que ya hice" |

## Uso

Pedí ayuda con `mv` en terminal, la conexión en SQLTools y consultas sobre películas (filtros, longitud de `tagline`, países, películas no estrenadas). La IA escribió consultas de ejemplo desde cero, sin ver el esquema real, y corrigió dos fragmentos míos. Casi todas las consultas no eran mías: pregunté cómo hacerlas.

## Errores

- **`mv` a carpetas inexistentes:** lo explicó la IA a partir del error que pegué.
- **Alias en el `WHERE`:** lo detectó la IA.
- **`SQLITE_MISUSE` con `ORDER BY ... DESC`:** lo localicé yo al probar sin `DESC`. El diagnóstico previo de la IA era una suposición.

## Valoración

| Criterio | Nota | Justificación |
|---|---|---|
| **Calidad** | 3/5 | Pego código y errores, pero casi nunca el esquema de la tabla. |
| **Proactividad** | 2/5 | Preguntas reactivas, salvo aislar el fallo del `ORDER BY`. |
| **Independencia** | 2/5 | Dependí de la IA para casi todas las consultas y no ajusté las respuestas por mi cuenta. |

**Conversación:** [Ver conversación completa](https://claude.ai/share/16af6345-e574-4485-8e76-c7ca3076fd6d)

# Uso de IA en prácticas SQL

**Código:** SQL-T4-4827

## Mensajes

| Campo | Valor |
|---|---|
| **Mensajes míos** | 5 (4 antes del prompt de resumen) |
| **Primer mensaje** | "me puedes explixar los tipos de datos en sql" |
| **Último mensaje** | "como lo pongo cuando solo tengo dos opciones (ej. macho/hembra)" |

## Uso

Pedí explicaciones teóricas:

- Tipos de datos de MySQL a partir de una imagen
- VARCHAR o TEXT para nombres de animales
- Opciones de tipo que me daba mi editor
- Cómo guardar valores binarios (macho/hembra)

La IA explicó los conceptos y escribió ejemplos desde cero (`CREATE TABLE pedidos`, `VARCHAR(50)`, `ENUM`). No revisó ni corrigió código completo mío.

## Errores

- **"Aninmal"** (errata en el nombre de mi columna): la detectó la IA.
- **Confusión STRING/VARCHAR**: la aclaró la IA cuando pregunté.
- **Motor no confirmado**: la IA supuso que usaba MySQL sin confirmarlo, aunque mi editor sugería STRING.

## Valoración

| Criterio | Nota | Justificación |
|---|:---:|---|
| **Calidad** | 4/5 | Explicaciones claras y correctas, pero no confirmó qué motor usaba. |
| **Proactividad** | 4/5 | Señaló la errata y propuso ejercicios sin que se los pidiera. |
| **Independencia** | 3/5 | Escribí mi propia tabla, pero consulté cada decisión de tipo. |

**Conversación:** [Ver conversación completa](https://claude.ai/share/4617ba15-ac1b-4873-a72c-eb634572d664)