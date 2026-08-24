% ==========================================================
% hechos.pl - Base de Conocimiento de la Isla
% ==========================================================

% --- Personajes ---
personaje(eric).
personaje(timmy).
personaje(kelvin).
personaje(virginia).

% --- Roles, Edades y Estados ---
protagonista(eric).
edad(eric, 30).

aliado(kelvin).
estado(kelvin, capturado).
no_habla(kelvin).

mutante(virginia).
puede_volverse_aliada(virginia).

% --- Inventario / Posesiones de los personajes ---
tiene(eric, hacha).
tiene(eric, encendedor).

% --- Habilidades y Comportamiento ---
habilidad(kelvin, cargar_troncos).
habilidad(kelvin, construir).
requiere_orden(kelvin, construir).

% --- Zonas de la Isla ---
zona(superficie).
zona(cuevas).
zona(bunkeres).

% --- Enemigos y Ubicación de Aparición ---
enemigo(canibales).
enemigo(mutantes).

aparece_en(canibales, superficie).
aparece_en(mutantes, superficie).
aparece_en(mutantes, cuevas).

% --- Requerimientos de Acceso ---
requiere_llave(bunkeres).

% --- Niveles de Peligro Fijos y Temporales ---
peligro(cuevas, alto).
peligro(bunkeres, bajo).

peligro_temporal(superficie, dia, medio).
peligro_temporal(superficie, noche, alto).

% --- Necesidades de Supervivencia de Eric ---
necesita(eric, refugio).
necesita(eric, comida).
necesita(eric, agua).

% --- Materiales y su Ubicación ---
material(troncos).
material(piedras).

ubicacion_material(troncos, superficie).
ubicacion_material(piedras, superficie).
