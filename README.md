# Sistema Recomendador de Películas

## 1. Información general

- **Nombre:** Sistema Recomendador de Películas
- **Asignatura:** Programación Declarativa
- **Lenguaje:** Prolog (SWI-Prolog)
- **Entorno:** Visual Studio Code
- **Modalidad:** Proyecto individual
- **Interfaz:** Consola
- **Estado:** Implementado y probado (MVP + ampliación)

## 2. ¿De qué trata el proyecto?

Este proyecto es un recomendador de películas hecho en Prolog. La idea es tener un catálogo de películas y, a partir de reglas lógicas, poder consultar ese catálogo y pedir recomendaciones según lo que uno busca.

No es un sistema de inteligencia artificial con aprendizaje automático. Funciona con una base de conocimiento (hechos) y reglas: Prolog revisa los datos y devuelve las películas que cumplen las condiciones.

## 3. Objetivo

Aplicar los contenidos de Programación Declarativa para construir un recomendador de películas en consola, usando hechos, reglas, consultas, comparaciones, backtracking, listas y `findall/3`.

## 4. ¿Cómo está modelado?

La base de conocimiento está en `src/recomendador.pl` y se organizó así:

### Hechos principales (catálogo)
- `pelicula(Titulo, Genero, DuracionMin, Valoracion).`
  - Ejemplo: `pelicula('Inception', ciencia_ficcion, 148, 8.8).`
  - El catálogo tiene 18 películas.

### Hechos de la ampliación (relaciones separadas)
En vez de cambiar `pelicula/4` por un predicado más grande (por ejemplo `pelicula/6`), se agregaron relaciones aparte:

- `anio_estreno(Titulo, Anio).` — año de estreno.
- `disponible_en(Titulo, Plataforma).` — plataforma donde está disponible.
- `pelicula_vista(Titulo).` — películas que el usuario ya vio (ejemplos).

**¿Por qué así?** Porque una misma película puede estar en más de una plataforma. Si se repitiera todo en `pelicula/6`, habría que duplicar título, género, duración y valoración. Con hechos separados se evita eso y las reglas del MVP siguen funcionando igual.

> Nota: los datos de disponibilidad en plataformas son de ejemplo para el proyecto y no representan la disponibilidad real o actual en cada país.

## 5. Funcionalidades

1. Consultar todas las películas del catálogo.
2. Buscar películas por género.
3. Buscar películas por duración máxima.
4. Buscar películas por valoración mínima.
5. Recomendar películas combinando varios criterios (género + duración + valoración).
6. Obtener todas las recomendaciones en una lista con `findall/3`.
7. Buscar películas estrenadas desde un año mínimo.
8. Buscar películas por plataforma.
9. Excluir películas ya vistas usando negación como fracaso (`\+`).

## 6. Reglas y predicados

| Predicado | Qué hace |
|---|---|
| `pelicula/4` | Hechos del catálogo (título, género, duración, valoración). |
| `anio_estreno/2` | Año de estreno de cada película. |
| `disponible_en/2` | Plataforma donde está disponible una película. |
| `por_genero/2` | Filtra por género. |
| `por_duracion_max/2` | Filtra por duración máxima (en minutos). |
| `por_valoracion_min/2` | Filtra por valoración mínima. |
| `estrenada_desde/2` | Filtra películas desde un año en adelante. |
| `por_plataforma/2` | Filtra por plataforma. |
| `recomendar/4` | Combina género, duración máxima y valoración mínima. |
| `recomendar_todas/4` | Devuelve todas las recomendaciones en una lista. |
| `pelicula_vista/1` | Hechos de ejemplo: películas ya vistas por el usuario. |
| `recomendar_no_vista/4` | Recomienda, pero excluye las ya vistas. |
| `recomendar_todas_no_vistas/4` | Lo mismo que el anterior, pero en lista. |

## 7. Cómo ejecutar el proyecto

### Requisito
- Tener instalado SWI-Prolog (el proyecto se probó con la versión 11.0.0).

### Abrir SWI-Prolog
Desde la carpeta del proyecto, abre la terminal de VS Code (PowerShell).

Si `swipl` está en el PATH, basta con:

```powershell
swipl
```

En mi caso lo tengo instalado en esta ruta, por eso uso:

```powershell
& 'C:\Program Files\swipl\bin\swipl.exe'
```

(Si lo tienes en otra carpeta, ajusta la ruta).

### Cargar el programa
Dentro de la consola de Prolog (`?-`):

```prolog
consult('src/recomendador.pl').
```

Si carga bien, responde `true.`

### Salir
```prolog
halt.
```

### Comprobación rápida (sin quedarse en la consola)
```powershell
& 'C:\Program Files\swipl\bin\swipl.exe' -g "consult('src/recomendador.pl'), halt."
```

## 8. Ejemplos de consultas

> Nota: si una consulta tiene varias respuestas, Prolog puede mostrar una y esperar.  
> Pulsa `;` para ver la siguiente o `.` para parar.

### Consultar el catálogo
```prolog
pelicula(Titulo, Genero, Duracion, Valoracion).
```

### Ver una película concreta
```prolog
pelicula('Inception', Genero, Duracion, Valoracion).
```

### Buscar por género
```prolog
por_genero(accion, Titulo).
```

### Buscar por duración máxima
```prolog
por_duracion_max(100, Titulo).
```

### Buscar por valoración mínima
```prolog
por_valoracion_min(8.0, Titulo).
```

### Recomendar combinando criterios
```prolog
recomendar(accion, 160, 8.0, Titulo).
```

### Obtener todas las recomendaciones en una lista
```prolog
recomendar_todas(comedia, 120, 8.0, Lista).
```

### Caso sin resultados
```prolog
recomendar(terror, 90, 9.0, Titulo).        % false (no hay coincidencias)
recomendar_todas(terror, 90, 9.0, Lista).   % Lista = []
```

### Buscar por año de estreno (desde un año)
```prolog
estrenada_desde(2015, Titulo).
```

### Buscar por plataforma
```prolog
por_plataforma(netflix, Titulo).
```

### Ver plataformas de una película
```prolog
disponible_en('Inception', Plataforma).
```

### Recomendar sin incluir películas ya vistas
```prolog
recomendar_no_vista(ciencia_ficcion, 200, 8.0, Titulo).
recomendar_todas_no_vistas(ciencia_ficcion, 200, 8.0, Lista).
```
En el ejemplo del proyecto, `Inception` y `The Matrix` están marcadas como vistas, así que la recomendación devuelve `Interstellar`.

## 9. Pruebas

Las pruebas realizadas (consultas y resultados obtenidos) están en:

- `docs/pruebas.md`

Ahí se incluyen casos del MVP y de la ampliación (año, plataforma, varias plataformas por película y exclusión de películas vistas).

## 10. Estructura del proyecto

```text
.
├── README.md
├── docs/
│   └── pruebas.md
└── src/
    └── recomendador.pl
```

## 11. Límites del proyecto

Para mantener el proyecto dentro del alcance de la asignatura, no se incluyó:

- Interfaz gráfica o web
- Base de datos externa
- Aprendizaje automático
- Menú interactivo por consola

## 12. Conclusión

El proyecto cumple el objetivo propuesto: permite consultar un catálogo de películas y generar recomendaciones a partir de reglas lógicas en Prolog. Además, la ampliación permite filtrar por año/plataforma y tener en cuenta películas ya vistas por el usuario.
