% =====================================================================
%  CI-3661 — Tarea 2 (Prolog) — Septiembre–Diciembre 2026
%  Problema 1: prelaciones
%  Nombre: Nazareth Colmenares
%  Carnet: 20-10017
% =====================================================================
:- encoding(utf8).
:- dynamic prela/2.     % para que las pruebas puedan agregar un ciclo

% ------------------------------------------------- hechos (no los cambies)
% prela(A, B): la materia A prela a la materia B, es decir, hay que
% aprobar A antes de poder inscribir B.
prela(ma1111, ma1112).
prela(ma1111, ci2525).
prela(ci2525, ci2526).
prela(ci2525, ci2611).
prela(ci2526, ci2527).
prela(ci2611, ci2612).
prela(ci2612, ci2613).
prela(ci2612, ci3641).
prela(ci2613, ci3661).
prela(ci3641, ci3661).
prela(ci3641, ci3725).
prela(ci2527, ci3725).
prela(ci2613, ci3825).
prela(ci3725, ci4721).

% ------------------------------------------------- tus predicados

% prelacion_total(?A, ?B)

% cadena(?A, ?B, ?Camino)

% no_miembro(+X, +Lista)

% cadena_segura(+A, ?B, ?Camino)

% prelacion_total(?A, ?B)
% A prela a B directamente o a través de materias intermedias.
prelacion_total(A, B) :-
    prela(A, B).

prelacion_total(A, B) :-
    prela(A, Intermedia),
    prelacion_total(Intermedia, B).

% cadena(?A, ?B, ?Camino)
% Camino va de A a B y cada materia prela directamente a la siguiente.
cadena(A, B, [A, B]) :-
    prela(A, B).

cadena(A, B, [A | Resto]) :-
    prela(A, Intermedia),
    cadena(Intermedia, B, Resto).

% no_miembro(+X, +Lista)
% X es distinto de todos los elementos de Lista.
no_miembro(_, []).
no_miembro(X, [Primero | Resto]) :-
    X \== Primero,
    no_miembro(X, Resto).

% cadena_segura(+A, ?B, ?Camino)
% Camino va de A a B por prelaciones directas sin repetir materias.
cadena_segura(A, B, Camino) :-
    cadena_sin_repetir(A, B, [A], Camino).

% cadena_sin_repetir(+A, ?B, +Visitadas, ?Camino)
% Camino va de A a B y cada materia después de A queda fuera de Visitadas
% y aparece una sola vez en el camino.
cadena_sin_repetir(A, B, Visitadas, [A, B]) :-
    prela(A, B),
    no_miembro(B, Visitadas).

cadena_sin_repetir(A, B, Visitadas, [A | Resto]) :-
    prela(A, Siguiente),
    no_miembro(Siguiente, Visitadas),
    cadena_sin_repetir(Siguiente, B, [Siguiente | Visitadas], Resto).
