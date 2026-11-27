% de momento no contiene reglas ejecutables de recomendación , lo que sis Contiene hechos, y eso es exactamente lo que necesitamos en esta partte 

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
