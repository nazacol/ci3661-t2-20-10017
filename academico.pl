% =====================================================================
%  CI-3661 — Tarea 2 (Prolog) — Septiembre–Diciembre 2026
%  Problema 2: base de datos académica
%  Nombre: Nazareth Colmenares
%  Carnet: 20-10017
% =====================================================================
:- encoding(utf8).

% ------------------------------------------------- hechos (no los cambies)
% dicta(Profesor, Materia)
dicta(leonardo, ci3661).
dicta(kazuko,   ci3725).
dicta(kazuko,   ci2613).
dicta(junko,    ma1111).

% cursa(Estudiante, Materia): el estudiante está o estuvo inscrito.
cursa(madoka, ma1111).
cursa(madoka, ci2613).
cursa(madoka, ci3661).
cursa(homura, ci2613).
cursa(homura, ci3725).
cursa(homura, ci3661).
cursa(sayaka, ci2613).
cursa(sayaka, ci3661).
cursa(kyoko,  ma1111).
cursa(kyoko,  ci3725).
cursa(mami,   ci3725).

% nota(Estudiante, Materia, Nota), sobre 100. Se aprueba con 50 o más.
nota(madoka, ma1111, 77).
nota(madoka, ci2613, 62).
nota(homura, ci2613, 98).
nota(homura, ci3725, 91).
nota(sayaka, ci2613, 41).
nota(kyoko,  ma1111, 35).
nota(kyoko,  ci3725, 48).
nota(mami,   ci3725, 85).
% Las demás inscripciones todavía no tienen nota (se están cursando).

% requisitos(Materia, Lista): las prelaciones directas de cada materia.
requisitos(ci3661, [ci2613, ci3641]).
requisitos(ci3725, [ci3641, ci2527]).
requisitos(ci3825, [ci2613]).
requisitos(ma1112, [ma1111]).
requisitos(ci2525, [ma1111]).

% ------------------------------------------------- Problema 2

% profesor_de(?Profesor, ?Estudiante)

% aprobado(?Estudiante, ?Materia)

% aplazado(?Estudiante)

% aprobo_todas(?Estudiante, +Materias)

% puede_inscribir(?Estudiante, ?Materia)

% companeros(?E1, ?E2)

% profesor_de(?Profesor, ?Estudiante)
% Profesor dicta una materia en la que Estudiante está o estuvo inscrito.
profesor_de(Profesor, Estudiante) :-
    dicta(Profesor, Materia),
    cursa(Estudiante, Materia).

% aprobado(?Estudiante, ?Materia)
% Estudiante cursó Materia y obtuvo una nota de 50 o más.
aprobado(Estudiante, Materia) :-
    cursa(Estudiante, Materia),
    nota(Estudiante, Materia, Nota),
    Nota >= 50.

% aplazado(?Estudiante)
% Estudiante tiene una nota menor que 50 en alguna materia.
aplazado(Estudiante) :-
    nota(Estudiante, _, Nota),
    Nota < 50.

% aprobo_todas(?Estudiante, +Materias)
% Estudiante aprobó cada materia de la lista Materias.
aprobo_todas(_, []).
aprobo_todas(Estudiante, [Materia | Resto]) :-
    aprobado(Estudiante, Materia),
    aprobo_todas(Estudiante, Resto).

% puede_inscribir(?Estudiante, ?Materia)
% Materia tiene requisitos registrados y Estudiante aprobó todos.
puede_inscribir(Estudiante, Materia) :-
    requisitos(Materia, Requisitos),
    aprobo_todas(Estudiante, Requisitos).

% companeros(?E1, ?E2)
% E1 y E2 son estudiantes distintos inscritos en una misma materia.
companeros(E1, E2) :-
    cursa(E1, Materia),
    cursa(E2, Materia),
    E1 \== E2.
