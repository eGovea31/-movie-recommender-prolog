% Sistema Recomendador de Peliculas
% Asignatura: Programacion Declarativa
% Lenguaje: Prolog (SWI-Prolog 11.0.0)
%
% Modelo de datos
% -------------------------
% pelicula(Titulo, Genero, DuracionMin, Valoracion).
%   Titulo       : atomo entre comillas simples si tiene mayusculas/espacios
%   Genero       : atomo en minusculas y consistente
%   DuracionMin  : entero (minutos)
%   Valoracion   : numero decimal entre 0 y 10
%
% Predicados previstos (se implementan progresivamente)
% ------------------------------------------------------ ---------------
% pelicula/4            Hechos del catalogo                 (Hito 1)
% por_genero/2          Filtro por genero                    (Hito 2)
% por_duracion_max/2    Filtro por duracion maxima           (Hito 2)
% por_valoracion_min/2  Filtro por valoracion minima         (Hito 2)
% recomendar/4          Criterios combinados                 (Hito 3)
% recomendar_todas/4    Todas las soluciones con findall/3   (Hito 3)
% estrenada_desde/2     Filtro por anio minimo               (Ampliacion)
% por_plataforma/2      Filtro por plataforma                (Ampliacion)
% pelicula_vista/1      Peliculas ya vistas por el usuario   (Ampliacion)
% recomendar_no_vista/4 Recomendacion excluyendo vistas      (Ampliacion)
% recomendar_todas_no_vistas/4  Lista sin vistas             (Ampliacion)
% 

% ----------------------------------------------------------------------------
% Base de conocimiento: catalogo de peliculas.
% pelicula(Titulo, Genero, DuracionMin, Valoracion).
% ----------------------------------------------------------------------------

% Accion
pelicula('Gladiator', accion, 155, 8.5).
pelicula('The Dark Knight', accion, 152, 9.0).
pelicula('Mission: Impossible - Fallout', accion, 147, 8.0).

% Comedia
pelicula('The Grand Budapest Hotel', comedia, 99, 8.1).
pelicula('Superbad', comedia, 113, 7.6).
pelicula('Groundhog Day', comedia, 101, 8.0).

% Drama
pelicula('The Shawshank Redemption', drama, 142, 9.3).
pelicula('Forrest Gump', drama, 142, 8.8).
pelicula('The Pianist', drama, 150, 8.5).

% Ciencia ficcion
pelicula('Inception', ciencia_ficcion, 148, 8.8).
pelicula('Interstellar', ciencia_ficcion, 169, 8.7).
pelicula('The Matrix', ciencia_ficcion, 136, 8.7).

% Animacion
pelicula('Toy Story', animacion, 81, 8.3).
pelicula('Spider-Man: Into the Spider-Verse', animacion, 117, 8.4).
pelicula('Up', animacion, 96, 8.3).

% Terror
pelicula('The Conjuring', terror, 112, 7.5).
pelicula('Hereditary', terror, 127, 7.9).
pelicula('Get Out', terror, 104, 7.8).

% ----------------------------------------------------------------------------
% Informacion adicional del catalogo (ampliacion)
% Se conserva pelicula/4 y se agregan relaciones independientes:
%   anio_estreno(Titulo, Anio).
%   disponible_en(Titulo, Plataforma).
% Asi una pelicula puede estar en varias plataformas sin duplicar sus datos.
% ----------------------------------------------------------------------------

% Anio de estreno
anio_estreno('Gladiator', 2000).
anio_estreno('The Dark Knight', 2008).
anio_estreno('Mission: Impossible - Fallout', 2018).
anio_estreno('The Grand Budapest Hotel', 2014).
anio_estreno('Superbad', 2007).
anio_estreno('Groundhog Day', 1993).
anio_estreno('The Shawshank Redemption', 1994).
anio_estreno('Forrest Gump', 1994).
anio_estreno('The Pianist', 2002).
anio_estreno('Inception', 2010).
anio_estreno('Interstellar', 2014).
anio_estreno('The Matrix', 1999).
anio_estreno('Toy Story', 1995).
anio_estreno('Spider-Man: Into the Spider-Verse', 2018).
anio_estreno('Up', 2009).
anio_estreno('The Conjuring', 2013).
anio_estreno('Hereditary', 2018).
anio_estreno('Get Out', 2017).

% Disponibilidad en plataformas
disponible_en('Gladiator', prime_video).
disponible_en('The Dark Knight', hbo_max).
disponible_en('Mission: Impossible - Fallout', prime_video).
disponible_en('Mission: Impossible - Fallout', hbo_max).
disponible_en('The Grand Budapest Hotel', netflix).
disponible_en('Superbad', netflix).
disponible_en('Groundhog Day', netflix).
disponible_en('Groundhog Day', prime_video).
disponible_en('The Shawshank Redemption', netflix).
disponible_en('Forrest Gump', netflix).
disponible_en('Forrest Gump', prime_video).
disponible_en('The Pianist', prime_video).
disponible_en('Inception', netflix).
disponible_en('Inception', hbo_max).
disponible_en('Interstellar', prime_video).
disponible_en('Interstellar', hbo_max).
disponible_en('The Matrix', hbo_max).
disponible_en('Toy Story', disney_plus).
disponible_en('Spider-Man: Into the Spider-Verse', netflix).
disponible_en('Up', disney_plus).
disponible_en('The Conjuring', hbo_max).
disponible_en('The Conjuring', netflix).
disponible_en('Hereditary', prime_video).
disponible_en('Get Out', netflix).
disponible_en('Get Out', hbo_max).

% ----------------------------------------------------------------------------
% Filtros simples (Hito 2)
% Regla: Cabeza :- Cuerpo.  La cabeza se cumple si se cumple el cuerpo.
% El guion bajo (_) es una variable que no necesitamos usar.
% ----------------------------------------------------------------------------

% por_genero(?Genero, ?Titulo)
% Se cumple si existe una pelicula con ese genero.
por_genero(Genero, Titulo) :-
    pelicula(Titulo, Genero, _, _).

% por_duracion_max(+DuracionMax, ?Titulo)
% Se cumple si la duracion de la pelicula es menor o igual que el maximo.
por_duracion_max(DuracionMax, Titulo) :-
    pelicula(Titulo, _, Duracion, _),
    Duracion =< DuracionMax.

% por_valoracion_min(+ValoracionMin, ?Titulo)
% Se cumple si la valoracion de la pelicula es mayor o igual que el minimo.
por_valoracion_min(ValoracionMin, Titulo) :-
    pelicula(Titulo, _, _, Valoracion),
    Valoracion >= ValoracionMin.

% ----------------------------------------------------------------------------
% Filtros de la ampliacion (anio y plataforma)
% ----------------------------------------------------------------------------

% estrenada_desde(+AnioMin, ?Titulo)
% Se cumple si la pelicula se estreno en AnioMin o despues.
estrenada_desde(AnioMin, Titulo) :-
    anio_estreno(Titulo, Anio),
    Anio >= AnioMin.

% por_plataforma(+Plataforma, ?Titulo)
% Se cumple si la pelicula esta disponible en la plataforma indicada.
por_plataforma(Plataforma, Titulo) :-
    disponible_en(Titulo, Plataforma).

% ----------------------------------------------------------------------------
% Recomendador combinado (Hito 3)
% ----------------------------------------------------------------------------

% recomendar(+Genero, +DuracionMax, +ValoracionMin, ?Titulo)
% Se cumple si la pelicula satisface los tres criterios a la vez.
% La coma entre objetivos es una conjuncion: todos deben cumplirse.
recomendar(Genero, DuracionMax, ValoracionMin, Titulo) :-
    por_genero(Genero, Titulo),
    por_duracion_max(DuracionMax, Titulo),
    por_valoracion_min(ValoracionMin, Titulo).

% recomendar_todas(+Genero, +DuracionMax, +ValoracionMin, -Lista)
% findall/3 recolecta todas las soluciones de recomendar/4 en una lista.
% Si no hay soluciones, Lista = [] (no falla).
recomendar_todas(Genero, DuracionMax, ValoracionMin, Lista) :-
    findall(Titulo,
            recomendar(Genero, DuracionMax, ValoracionMin, Titulo),
            Lista).

% ----------------------------------------------------------------------------
% Preferencias del usuario (ampliacion)
% ----------------------------------------------------------------------------

% pelicula_vista(Titulo).
% Hechos de ejemplo: peliculas que el usuario ya vio.
pelicula_vista('Inception').
pelicula_vista('The Matrix').

% recomendar_no_vista(+Genero, +DuracionMax, +ValoracionMin, ?Titulo)
% Recomienda peliculas que cumplan los criterios y que no esten vistas.
% Importante: \+ se aplica despues de recomendar/4, cuando Titulo ya esta ligado.
recomendar_no_vista(Genero, DuracionMax, ValoracionMin, Titulo) :-
    recomendar(Genero, DuracionMax, ValoracionMin, Titulo),
    \+ pelicula_vista(Titulo).

% recomendar_todas_no_vistas(+Genero, +DuracionMax, +ValoracionMin, -Lista)
% Devuelve en una lista las recomendaciones no vistas.
% Si no hay soluciones, Lista = [].
recomendar_todas_no_vistas(Genero, DuracionMax, ValoracionMin, Lista) :-
    findall(Titulo,
            recomendar_no_vista(Genero, DuracionMax, ValoracionMin, Titulo),
            Lista).
