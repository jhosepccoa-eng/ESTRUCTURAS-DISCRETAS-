% ============================================================
% PROGRAMA: NUMERO CROMATICO DE UN GRAFO
% Compatible con SWI-Prolog
% ============================================================

% -------------------- 1. DEFINICION DEL GRAFO --------------------
% Se define el conjunto de vertices y las aristas del grafo.
% Cada arista conecta dos vertices.

vertices([a,b,c,d,e]).

arista(a,b).
arista(a,c).
arista(b,c).
arista(b,d).
arista(c,e).
arista(d,e).

% -------------------- 2. RELACION DE ADYACENCIA --------------------
% El grafo es no dirigido: si X conecta con Y, Y conecta con X.

adyacente(X,Y) :-
    arista(X,Y).

adyacente(X,Y) :-
    arista(Y,X).

% -------------------- 3. COMPROBACION DE CONFLICTOS --------------------
% Comprueba si un vertice tiene un vecino con el mismo color.

conflicto(V,Color,Asignados) :-
    adyacente(V,U),
    member(U-Color,Asignados).

% -------------------- 4. ASIGNACION DE COLORES --------------------
% Asigna un color a cada vertice evitando conflictos.
% Colores contiene los colores disponibles.
% Asignados almacena los vertices que ya tienen color.

asignar([],_,Asignados,Asignados).

asignar([V|Vs],Colores,Asignados,Resultado) :-
    member(Color,Colores),
    \+ conflicto(V,Color,Asignados),
    asignar(Vs,Colores,[V-Color|Asignados],Resultado).

% -------------------- 5. CALCULO DEL NUMERO CROMATICO --------------------
% Prueba cantidades de colores desde 1 hasta el numero de vertices.
% Se detiene en la primera cantidad que permite colorear el grafo.
% Por ello, K corresponde al numero cromatico minimo.

numero_cromatico(K,Coloreo) :-
    vertices(Vs),
    length(Vs,N),
    between(1,N,K),
    numlist(1,K,Colores),
    asignar(Vs,Colores,[],Coloreo),
    !.

% ============================================================
% FIN DEL PROGRAMA
% ============================================================

% -------------------- CONSULTA PRINCIPAL --------------------
% Ejecutar en SWI-Prolog:
%
% ?- numero_cromatico(K,Coloreo).
%
% Resultado esperado:
%
% K = 3,
% Coloreo = [e-2,d-1,c-3,b-2,a-1].
%
% El grafo contiene un triangulo formado por a, b y c,
% por lo que necesita al menos tres colores.
% La asignacion encontrada demuestra que tres colores son
% suficientes. Por tanto, su numero cromatico es 3.
%
% -------------------- OTRAS CONSULTAS --------------------
%
% ?- vertices(V).
% ?- arista(a,b).
% ?- adyacente(a,c).
% ?- conflicto(a,1,[b-1]).
