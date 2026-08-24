% ==========================================================
% reglas.pl - Reglas de Inferencia para la Isla
% ==========================================================

% Carga de la base de hechos
:- consult('hechos.pl').

% -------------------------------------------------------------------------
% Regla 1: zona_peligrosa(Zona, Momento)
% Propósito: Determina si una zona representa un peligro alto en un momento 
%            determinado (dia/noche) o intrínsecamente, o bien si existen 
%            enemigos acechando en ella.
% Conectores usados: ',' (AND) y ';' (OR).
% -------------------------------------------------------------------------
zona_peligrosa(Zona, Momento) :-
    zona(Zona),
    (
        peligro(Zona, alto) ;
        peligro_temporal(Zona, Momento, alto) ;
        aparece_en(_Enemigo, Zona)
    ).

% -------------------------------------------------------------------------
% Regla 2: posible_aliado(Personaje)
% Propósito: Identifica a los personajes que pueden brindar apoyo en la isla,
%            ya sea porque son aliados o porque tienen potencial de serlo,
%            excluyendo a Eric (el protagonista).
% Conectores y comparaciones: ',' (AND), ';' (OR) y desigualdad '\='.
% -------------------------------------------------------------------------
posible_aliado(Personaje) :-
    personaje(Personaje),
    Personaje \= eric,
    (
        aliado(Personaje) ; 
        puede_volverse_aliada(Personaje)
    ).

% -------------------------------------------------------------------------
% Regla 3: puede_construir_refugio(Personaje, OrdenDada)
% Propósito: Determina si un personaje puede construir un refugio para suplir 
%            la necesidad de Eric. Requiere que tenga la habilidad de construir,
%            que la orden recibida sea afirmativa ('si') y que los materiales 
%            necesarios (troncos y piedras) se ubiquen en la superficie.
% Conectores y comparaciones: ',' (AND) y comparación de igualdad '=='.
% -------------------------------------------------------------------------
puede_construir_refugio(Personaje, OrdenDada) :-
    habilidad(Personaje, construir),
    OrdenDada == si,
    ubicacion_material(troncos, superficie),
    ubicacion_material(piedras, superficie).

% -------------------------------------------------------------------------
% Regla 4: puede_explorar(Personaje, Zona)
% Propósito: Evalúa si un personaje cuenta con los requerimientos necesarios 
%            para explorar una zona según su dificultad:
%            - Búnkeres: Requiere tener llaves.
%            - Cuevas: Requiere hacha Y encendedor.
%            - Superficie: Requiere al menos hacha O encendedor.
% Conectores y comparaciones: ',' (AND), ';' (OR) y comparación de igualdad '=='.
% -------------------------------------------------------------------------
puede_explorar(Personaje, Zona) :-
    personaje(Personaje),
    zona(Zona),
    (
        (Zona == bunkeres, tiene(Personaje, llaves)) ;
        (Zona == cuevas, tiene(Personaje, encendedor), tiene(Personaje, hacha)) ;
        (Zona == superficie, (tiene(Personaje, hacha) ; tiene(Personaje, encendedor)))
    ).

% -------------------------------------------------------------------------
% Regla 5: lider_supervivencia(Personaje)
% Propósito: Determina si un personaje califica como líder del grupo de 
%            supervivencia comprobando que sea protagonista, mayor de edad (>= 18) 
%            y posea herramientas de defensa/supervivencia básicas.
% Conectores y comparaciones: ',' (AND) y comparación numérica '>='.
% -------------------------------------------------------------------------
lider_supervivencia(Personaje) :-
    protagonista(Personaje),
    edad(Personaje, Edad),
    Edad >= 18,
    tiene(Personaje, hacha),
    tiene(Personaje, encendedor).
