% ============================================================
% PROGRAMA: RELACIONES FAMILIARES EN PROLOG
% Compatible con SWI-Prolog
% ============================================================

% -------------------- 1. GENERO --------------------

hombre(juan).
hombre(carlos).
hombre(pedro).
hombre(luis).
hombre(ricardo).
hombre(miguel).
hombre(diego).
hombre(jose).
hombre(andres).
hombre(mario).

mujer(maria).
mujer(ana).
mujer(laura).
mujer(carmen).
mujer(rosa).
mujer(sofia).
mujer(elena).
mujer(lucia).
mujer(patricia).
mujer(valeria).

% -------------------- 2. RELACIONES DE PARENTESCO --------------------
% progenitor(PadreOMadre, HijoOHija).

progenitor(juan, carlos).
progenitor(maria, carlos).
progenitor(juan, ana).
progenitor(maria, ana).
progenitor(juan, pedro).
progenitor(maria, pedro).

progenitor(carlos, diego).
progenitor(laura, diego).
progenitor(carlos, sofia).
progenitor(laura, sofia).

progenitor(ana, miguel).
progenitor(ricardo, miguel).
progenitor(ana, elena).
progenitor(ricardo, elena).

progenitor(pedro, lucia).
progenitor(rosa, lucia).
progenitor(pedro, jose).
progenitor(rosa, jose).

progenitor(miguel, mario).
progenitor(carmen, mario).
progenitor(miguel, valeria).
progenitor(carmen, valeria).

progenitor(diego, andres).
progenitor(patricia, andres).

% -------------------- 3. RELACIONES BASICAS --------------------

padre(X, Y) :-
    hombre(X),
    progenitor(X, Y).

madre(X, Y) :-
    mujer(X),
    progenitor(X, Y).

hijo(X, Y) :-
    hombre(X),
    progenitor(Y, X).

hija(X, Y) :-
    mujer(X),
    progenitor(Y, X).

% Dos personas son hermanos si comparten al menos un progenitor.
% La condición X \= Y evita que una persona sea hermana de sí misma.

hermanos(X, Y) :-
    progenitor(P, X),
    progenitor(P, Y),
    X \= Y.

hermano(X, Y) :-
    hombre(X),
    hermanos(X, Y).

hermana(X, Y) :-
    mujer(X),
    hermanos(X, Y).

% -------------------- 4. ABUELOS Y NIETOS --------------------

abuelo(X, Y) :-
    hombre(X),
    progenitor(X, Z),
    progenitor(Z, Y).

abuela(X, Y) :-
    mujer(X),
    progenitor(X, Z),
    progenitor(Z, Y).

nieto(X, Y) :-
    hombre(X),
    abuelo_o_abuela(Y, X).

nieta(X, Y) :-
    mujer(X),
    abuelo_o_abuela(Y, X).

abuelo_o_abuela(X, Y) :-
    progenitor(X, Z),
    progenitor(Z, Y).

% -------------------- 5. TIOS, TIAS, SOBRINOS Y SOBRINAS --------------------

tio_o_tia(X, Y) :-
    progenitor(P, Y),
    hermanos(X, P).

tio(X, Y) :-
    hombre(X),
    tio_o_tia(X, Y).

tia(X, Y) :-
    mujer(X),
    tio_o_tia(X, Y).

sobrino_o_sobrina(X, Y) :-
    tio_o_tia(Y, X).

sobrino(X, Y) :-
    hombre(X),
    sobrino_o_sobrina(X, Y).

sobrina(X, Y) :-
    mujer(X),
    sobrino_o_sobrina(X, Y).

% -------------------- 6. PRIMOS Y PRIMAS --------------------

primos(X, Y) :-
    progenitor(P1, X),
    progenitor(P2, Y),
    hermanos(P1, P2),
    X \= Y.

primo(X, Y) :-
    hombre(X),
    primos(X, Y).

prima(X, Y) :-
    mujer(X),
    primos(X, Y).

% -------------------- 7. ANCESTROS Y DESCENDIENTES --------------------

ancestro(X, Y) :-
    progenitor(X, Y).

ancestro(X, Y) :-
    progenitor(X, Z),
    ancestro(Z, Y).

descendiente(X, Y) :-
    ancestro(Y, X).

% -------------------- 8. PAREJAS Y FAMILIA POLITICA --------------------

pareja(juan, maria).
pareja(carlos, laura).
pareja(ana, ricardo).
pareja(pedro, rosa).
pareja(miguel, carmen).
pareja(diego, patricia).

pareja_de(X, Y) :-
    pareja(X, Y).

pareja_de(X, Y) :-
    pareja(Y, X).

suegro(X, Y) :-
    hombre(X),
    pareja_de(Y, P),
    progenitor(X, P).

suegra(X, Y) :-
    mujer(X),
    pareja_de(Y, P),
    progenitor(X, P).

yerno(X, Y) :-
    hombre(X),
    pareja_de(X, P),
    progenitor(Y, H),
    pareja_de(H, P).

nuera(X, Y) :-
    mujer(X),
    pareja_de(X, P),
    progenitor(Y, H),
    pareja_de(H, P).

% -------------------- 9. PADRASTROS E HIJASTROS --------------------

padrastro(X, Y) :-
    hombre(X),
    pareja_de(X, P),
    progenitor(P, Y),
    \+ progenitor(X, Y).

madrastra(X, Y) :-
    mujer(X),
    pareja_de(X, P),
    progenitor(P, Y),
    \+ progenitor(X, Y).

hijastro(X, Y) :-
    hombre(X),
    (padrastro(Y, X) ; madrastra(Y, X)).

hijastra(X, Y) :-
    mujer(X),
    (padrastro(Y, X) ; madrastra(Y, X)).

% -------------------- 10. CUNADOS Y CUNADAS --------------------

cunado(X, Y) :-
    hombre(X),
    pareja_de(Y, P),
    hermanos(X, P).

cunada(X, Y) :-
    mujer(X),
    pareja_de(Y, P),
    hermanos(X, P).

% -------------------- 11. BISABUELOS Y BISNIETOS --------------------

bisabuelo(X, Y) :-
    hombre(X),
    progenitor(X, A),
    progenitor(A, B),
    progenitor(B, Y).

bisabuela(X, Y) :-
    mujer(X),
    progenitor(X, A),
    progenitor(A, B),
    progenitor(B, Y).

bisnieto(X, Y) :-
    hombre(X),
    bisabuelo_o_bisabuela(Y, X).

bisnieta(X, Y) :-
    mujer(X),
    bisabuelo_o_bisabuela(Y, X).

bisabuelo_o_bisabuela(X, Y) :-
    progenitor(X, A),
    progenitor(A, B),
    progenitor(B, Y).

% ============================================================
% FIN DEL PROGRAMA
% ============================================================

% EJEMPLOS DE CONSULTAS (ejecutarlas una por una):
%
% ?- padre(juan, carlos).
% ?- madre(maria, ana).
% ?- hermano(carlos, ana).
% ?- hermana(ana, pedro).
% ?- abuelo(juan, diego).
% ?- tio(ana, sofia).
% ?- prima(sofia, miguel).
% ?- ancestro(juan, andres).
% ?- descendiente(andres, juan).
% ?- pareja_de(carlos, laura).
