# Pruebas del MVP — Sistema Recomendador de Películas

## Entorno

- **SWI-Prolog:** 11.0.0 (x64-win64)
- **Archivo probado:** `src/recomendador.pl`
- **Fecha de ejecución:** 2026-12-04
- **Comando de carga:**

```powershell
& 'C:\Program Files\swipl\bin\swipl.exe'
?- consult('src/recomendador.pl').
```

## Casos de prueba

| # | Objetivo | Consulta | Resultado esperado | Resultado obtenido | Estado |
|---|---|---|---|---|---|
| 1 | Cargar catálogo completo | `aggregate_all(count, pelicula(_,_,_,_), N).` | `N = 18` | `N = 18` | OK |
| 2 | Consultar película concreta | `pelicula('Inception', G, D, V).` | `G = ciencia_ficcion, D = 148, V = 8.8` | `G = ciencia_ficcion, D = 148, V = 8.8` | OK |
| 3 | Filtrar por género | `findall(T, por_genero(accion, T), L).` | 3 películas de acción | `L = ['Gladiator','The Dark Knight','Mission: Impossible - Fallout']` | OK |
| 4 | Filtrar por duración máxima | `findall(T, por_duracion_max(100, T), L).` | Películas con duración <= 100 | `L = ['The Grand Budapest Hotel','Toy Story','Up']` | OK |
| 5 | Filtrar por valoración mínima | `findall(T, por_valoracion_min(8.0, T), L).` | 14 películas con valoración >= 8.0 | `N = 14, L = ['Gladiator','The Dark Knight','Mission: Impossible - Fallout','The Grand Budapest Hotel','Groundhog Day','The Shawshank Redemption','Forrest Gump','The Pianist','Inception','Interstellar','The Matrix','Toy Story','Spider-Man: Into the Spider-Verse','Up']` | OK |
| 6 | Recomendación combinada | `findall(T, recomendar(accion,160,8.0,T), L).` | Películas de acción, <=160 min, >=8.0 | `L = ['Gladiator','The Dark Knight','Mission: Impossible - Fallout']` | OK |
| 7 | Todas las recomendaciones en lista | `recomendar_todas(comedia,120,8.0,L).` | Lista con comedias que cumplen criterios | `L = ['The Grand Budapest Hotel','Groundhog Day']` | OK |
| 8 | Sin resultados con `recomendar/4` | `recomendar(terror,90,9.0,T).` | Falla (no hay soluciones) | `false` | OK |
| 9 | Sin resultados con `recomendar_todas/4` | `recomendar_todas(terror,90,9.0,L).` | Lista vacía | `L = []` | OK |

## Observaciones

- **`recomendar/4` vs `recomendar_todas/4`:** cuando no hay coincidencias, `recomendar/4` falla (`false`) porque no existe ninguna unificación que satisfaga todos los objetivos; `recomendar_todas/4` devuelve `[]` porque `findall/3` recolecta soluciones y, si no encuentra ninguna, produce una lista vacía.
- **Backtracking:** en las consultas que devuelven varias soluciones, Prolog puede mostrar una solución por vez; en estas pruebas se usó `findall/3` para capturar todas las soluciones de forma reproducible.
- **Caso límite usado:** `Mission: Impossible - Fallout` tiene valoración 8.0 exacta y entra en filtros `>= 8.0`; `Gladiator` tiene 155 min, por eso el caso combinado de acción se probó con `160` como duración máxima.
