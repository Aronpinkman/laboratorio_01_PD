# Supervivencia en la Isla - Base de Conocimiento en Prolog

Proyecto desarrollado en Prolog (`SWI-Prolog`) que modela la base de conocimiento y reglas de inferencia para la supervivencia en la isla inspirada en *Sons of the Forest*.

---

## 📁 Estructura del Proyecto

El proyecto está dividido en dos archivos `.pl` modulares:

- **[`hechos.pl`](./hechos.pl)**: Contiene exclusivamente los hechos (la base de conocimiento): personajes, roles, inventario, habilidades, zonas, enemigos, niveles de peligro, necesidades y materiales.
- **[`reglas.pl`](./reglas.pl)**: Contiene las reglas lógicas que infieren nuevo conocimiento utilizando conectores lógicos (`,` para AND, `;` para OR) y comparaciones (`\=`, `==`, `>=`). Carga automáticamente `hechos.pl` mediante `:- consult('hechos.pl').`.

---

## 🧠 Descripción de las Reglas Implementadas

1. **`zona_peligrosa(Zona, Momento)`**:
   - **Propósito**: Determina si una zona representa peligro alto (ya sea fijo o por momento del día) o por presencia de enemigos.
   - **Conectores**: Utiliza `,` (AND) y `;` (OR).

2. **`posible_aliado(Personaje)`**:
   - **Propósito**: Identifica personajes que pueden colaborar con Eric (aliados directos o potenciales) excluyendo al protagonista.
   - **Conectores y Comparación**: `,` (AND), `;` (OR) y `\=` (desigualdad).

3. **`puede_construir_refugio(Personaje, OrdenDada)`**:
   - **Propósito**: Verifica si un personaje puede construir refugio si cuenta con la habilidad, si la orden fue dada (`'si'`) y si hay troncos y piedras en la superficie.
   - **Conectores y Comparación**: `,` (AND) e igualdad `==`.

4. **`puede_explorar(Personaje, Zona)`**:
   - **Propósito**: Evalúa si un personaje cumple los requisitos para explorar búnkeres (llaves), cuevas (hacha y encendedor) o superficie (hacha o encendedor).
   - **Conectores y Comparación**: `,` (AND), `;` (OR) e igualdad `==`.

5. **`lider_supervivencia(Personaje)`**:
   - **Propósito**: Verifica que el líder sea el protagonista, mayor de edad ($\ge 18$) y posea hacha y encendedor.
   - **Conectores y Comparación**: `,` (AND) y comparación aritmética `>=`.

---

## 🚀 Cómo Ejecutar en SWI-Prolog

### 1. Iniciar el entorno
Desde la terminal, en la carpeta del proyecto, ejecuta:

```bash
swipl reglas.pl
```

### 2. Consultas de prueba recomendadas

```prolog
% 1. ¿Quiénes pueden ser aliados en la isla?
?- posible_aliado(X).
% Resultado: X = kelvin ; X = virginia.

% 2. ¿Qué zonas son peligrosas durante la noche?
?- zona_peligrosa(Zona, noche).
% Resultado: superficie, cuevas.

% 3. ¿Puede Kelvin construir un refugio si se le ordena?
?- puede_construir_refugio(kelvin, si).
% Resultado: true.

% 4. ¿Puede Kelvin construir sin orden?
?- puede_construir_refugio(kelvin, no).
% Resultado: false.

% 5. ¿Qué zonas puede explorar Eric con su equipo actual?
?- puede_explorar(eric, Zona).
% Resultado: superficie, cuevas.

% 6. ¿Quién es el líder calificado de supervivencia?
?- lider_supervivencia(Lider).
% Resultado: Lider = eric.
```

---

## 📤 Pasos para subir a GitHub

Para subir este proyecto a un repositorio público en GitHub:

1. **Inicializar git y hacer commit:**
   ```bash
   git init
   git add hechos.pl reglas.pl README.md
   git commit -m "feat: Base de conocimientos y reglas en Prolog"
   ```

2. **Crear el repositorio en GitHub:**
   - Entra a [github.com/new](https://github.com/new).
   - Crea un repositorio público llamado, por ejemplo, `prolog-supervivencia-isla`.

3. **Vincular el repositorio remoto y subirlo:**
   ```bash
   git branch -M main
   git remote add origin https://github.com/TU_USUARIO/TU_REPOSITORIO.git
   git push -u origin main
   ```
