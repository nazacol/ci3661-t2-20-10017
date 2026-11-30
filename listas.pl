% =====================================================================
%  CI-3661 — Tarea 2 (Prolog) — Septiembre–Diciembre 2026
%  Problema 3: compresión de listas
%  Nombre: Nazareth Colmenares
%  Carnet: 20-10017
% =====================================================================
:- encoding(utf8).

% comprimir(+Lista, ?Comprimida)

% expandir(+Comprimida, ?Lista)

% comprimir(+Lista, ?Comprimida)
% Comprimida contiene un par Elemento-Cantidad por cada grupo consecutivo.
comprimir([], []).
comprimir([Elemento | Resto], [Elemento-Cantidad | Comprimida]) :-
    contar_corrida(Elemento, Resto, 1, Cantidad, Pendiente),
    comprimir(Pendiente, Comprimida).

% contar_corrida(+Elemento, +Lista, +Acumulado, ?Cantidad, ?Pendiente)
% Cantidad es Acumulado más las repeticiones de Elemento al inicio de Lista.
% Pendiente contiene los elementos que quedan después de esas repeticiones.
contar_corrida(_, [], Acumulado, Acumulado, []).
contar_corrida(Elemento, [Elemento | Resto], Acumulado, Cantidad, Pendiente) :-
    NuevoAcumulado is Acumulado + 1,
    contar_corrida(Elemento, Resto, NuevoAcumulado, Cantidad, Pendiente).
contar_corrida(Elemento, [Siguiente | Resto], Acumulado, Acumulado, [Siguiente | Resto]) :-
    Elemento \== Siguiente.

% expandir(+Comprimida, ?Lista)
% Lista contiene cada elemento repetido según la cantidad positiva de su par.
expandir([], []).
expandir([Elemento-Cantidad | Resto], Lista) :-
    Cantidad > 0,
    repetir_elemento(Elemento, Cantidad, Lista, Pendiente),
    expandir(Resto, Pendiente).

% repetir_elemento(+Elemento, +Cantidad, ?Lista, ?Pendiente)
% Lista empieza con Cantidad copias de Elemento y continúa con Pendiente.
repetir_elemento(_, 0, Pendiente, Pendiente).
repetir_elemento(Elemento, Cantidad, [Elemento | Resto], Pendiente) :-
    Cantidad > 0,
    Siguiente is Cantidad - 1,
    repetir_elemento(Elemento, Siguiente, Resto, Pendiente).
