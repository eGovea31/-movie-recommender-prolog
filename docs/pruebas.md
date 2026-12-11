# Pruebas del proyecto — Sistema Recomendador de Películas

## Entorno

- **SWI-Prolog:** 11.0.0 (x64-win64)
- **Archivo probado:** `src/recomendador.pl`
- **Fecha de ejecución:** 2026-12-08
- **Comando de carga:**

```powershell
& 'C:\Program Files\swipl\bin\swipl.exe'
?- consult('src/recomendador.pl').
```

## Casos de prueba (MVP)

| # | Objetivo | Consulta | Resultado esperado | Resultado obtenido | Estado |
|---|---|---|---|---|---|
| 1 | Cargar catálogo completo | `aggregate_all(count, pelicula(_,_,_,_), N).` | `N = 18` | `N = 18` | OK |
| 2 | Consultar película concreta | `pelicula('Inception', G, D, V).` | `G = ciencia_ficcion, D = 148, V = 8.8` | `G = ciencia_ficcion, D = 148, V = 8.8` | OK |
| 3 | Filtrar por género | `findall(T, por_genero(accion, T), L).` | 3 películas de acción | `L = ['Gladiator','The Dark Knight','Mission: Impossible - Fallout']` | OK |
| 4 | Filtrar por duración máxima | `findall(T, por_duracion_max(100, T), L).` | Películas con duración <= 100 | `L = ['The Grand Budapest Hotel','Toy Story','Up']` | OK |
| 5 | Filtrar por valoración mínima | `findall(T, por_valoracion_min(8.0, T), L), length(L, N).` | 14 películas con valoración >= 8.0 | `N = 14, L = ['Gladiator','The Dark Knight','Mission: Impossible - Fallout','The Grand Budapest Hotel','Groundhog Day','The Shawshank Redemption','Forrest Gump','The Pianist','Inception','Interstellar','The Matrix','Toy Story','Spider-Man: Into the Spider-Verse','Up']` | OK |
| 6 | Recomendación combinada | `findall(T, recomendar(accion,160,8.0,T), L).` | Películas de acción, <=160 min, >=8.0 | `L = ['Gladiator','The Dark Knight','Mission: Impossible - Fallout']` | OK |
| 7 | Todas las recomendaciones en lista | `recomendar_todas(comedia,120,8.0,L).` | Lista con comedias que cumplen criterios | `L = ['The Grand Budapest Hotel','Groundhog Day']` | OK |
| 8 | Sin resultados con `recomendar/4` | `recomendar(terror,90,9.0,T).` | Falla (no hay soluciones) | `false` | OK |
| 9 | Sin resultados con `recomendar_todas/4` | `recomendar_todas(terror,90,9.0,L).` | Lista vacía | `L = []` | OK |

## Casos de prueba (ampliación)

| # | Objetivo | Consulta | Resultado esperado | Resultado obtenido | Estado |
|---|---|---|---|---|---|
| 10 | Filtrar por año mínimo | `findall(T, estrenada_desde(2015, T), L).` | Películas estrenadas desde 2015 | `L = ['Mission: Impossible - Fallout','Spider-Man: Into the Spider-Verse','Hereditary','Get Out']` | OK |
| 11 | Filtrar por plataforma | `findall(T, por_plataforma(netflix, T), L), length(L, N).` | Películas disponibles en Netflix | `N = 9, L = ['The Grand Budapest Hotel','Superbad','Groundhog Day','The Shawshank Redemption','Forrest Gump','Inception','Spider-Man: Into the Spider-Verse','The Conjuring','Get Out']` | OK |
| 12 | Película en varias plataformas | `findall(P, disponible_en('Inception', P), L).` | Inception aparece en más de una plataforma | `L = [netflix,hbo_max]` | OK |
| 13 | Recomendar excluyendo vistas | `recomendar_todas_no_vistas(ciencia_ficcion,200,8.0,L).` | Recomienda ciencia ficción sin incluir las vistas | `L = ['Interstellar']` | OK |
| 14 | Consulta individual excluyendo vistas | `recomendar_no_vista(ciencia_ficcion,200,8.0,T).` | Devuelve una recomendación no vista | `T = 'Interstellar'` | OK |
| 15 | Sin resultados al excluir vistas | `recomendar_todas_no_vistas(ciencia_ficcion,200,8.8,L).` | Si la única opción está vista, la lista queda vacía | `L = []` | OK |

## Observaciones

- **`recomendar/4` vs `recomendar_todas/4`:** cuando no hay coincidencias, `recomendar/4` falla (`false`) porque no existe ninguna unificación que satisfaga todos los objetivos; `recomendar_todas/4` devuelve `[]` porque `findall/3` recolecta soluciones y, si no encuentra ninguna, produce una lista vacía.
- **Backtracking:** en las consultas que devuelven varias soluciones, Prolog puede mostrar una solución por vez; en estas pruebas se usó `findall/3` para capturar todas las soluciones de forma reproducible.
- **Caso límite usado:** `Mission: Impossible - Fallout` tiene valoración 8.0 exacta y entra en filtros `>= 8.0`; `Gladiator` tiene 155 min, por eso el caso combinado de acción se probó con `160` como duración máxima.
- **Modelo de la ampliación:** se mantuvo `pelicula/4` y se agregaron `anio_estreno/2`, `disponible_en/2` y `pelicula_vista/1` como hechos separados. Así una película puede estar en varias plataformas sin duplicar sus datos.
- **Negación como fracaso (`\+`):** en `recomendar_no_vista/4` se usa `\+ pelicula_vista(Titulo)` después de `recomendar/4`, cuando `Titulo` ya está ligado. Por eso la exclusión funciona de forma segura.
