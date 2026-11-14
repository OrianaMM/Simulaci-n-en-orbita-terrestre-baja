# Simulación en Órbita Terrestre Baja (LEO) — Misión Artemis

Trabajo Práctico Integrador Final · Algoritmos y Estructuras de Datos
Universidad Tecnológica Nacional, Facultad Regional Resistencia · Ingeniería en Sistemas de Información

---

## 1. Integrantes y comisión

| Integrante | Usuario de GitHub | Parte principal |
|---|---|---|
| Ignacio Perez Gudiño | `Nacho12pg` | Menú de consola, validaciones de entrada, `simularManiobraLateral` |
| Oriana Morcillo | `OrianaMM` | Cálculos físicos (`fisica.c`) y análisis (`analisis.c`) |
| Juan José Maciel | `juanjomaciel` | Interfaz gráfica con Raylib (`interfaz.c`), estructura del repositorio |

**Comisión:** K1.1

---

## 2. Escenario asignado

**Situación-Problema 2: Inserción y estabilidad en Órbita Terrestre Baja (MCU y gravitación).**

Tras apagar sus motores de ascenso, la nave Orion queda en una órbita circular a una altura
constante sobre la superficie terrestre. El programa permite consultar las magnitudes de esa
órbita, modificar los datos de la misión y analizar el efecto de un pulso de propulsor lateral.

### Datos de la misión (valores por defecto)

| Parámetro | Símbolo | Valor |
|---|---|---|
| Altura orbital | h | 192.000 m |
| Radio medio terrestre | RT | 6.371.000 m |
| Radio orbital | r = RT + h | 6.563.000 m |
| Masa de la Tierra | MT | 5,972 × 10²⁴ kg |
| Masa de Orion | m | 33.000 kg |
| Constante de gravitación | G | 6,674 × 10⁻¹¹ N·m²/kg² |

### Preguntas que resuelve el programa

| Pregunta del enunciado | Fórmula | Resultado de referencia |
|---|---|---|
| a. Fuerza gravitatoria como fuerza centrípeta y velocidad orbital | `G·MT·m/r² = m·v²/r` → `v = √(G·MT/r)` | v ≈ 7.792,95 m/s (≈ 7,79 km/s) |
| b. Período orbital | `T = 2π·r / v` | T ≈ 5.291,5 s (≈ 88,19 min) |
| c. Aceleración centrípeta | `ac = v² / r` | ac ≈ 9,25 m/s² (≈ 0,94 g) |
| d. Pulso lateral a = 0,50 m/s² durante Δt | `v_lat = a·Δt`, `Δs = ½·a·Δt²` | Δt = 10 s → 5 m/s y 25 m |

---

## 3. Reglas de uso y funcionamiento

El programa se ejecuta por consola y muestra un menú principal:

```
=== ARTEMIS: Orion en orbita terrestre baja ===
Altura: 192000 m | Masa: 33000 kg | Radio orbital: 6563000 m

1. Analisis (gravedad = fuerza centripeta)
2. Resultados orbitales
3. Pulso con propulsor lateral
4. Modificar parametros
5. Simulacion grafica
0. Salir
```

| Opción | Qué hace |
|---|---|
| 1 | Muestra la demostración de que la gravedad actúa como fuerza centrípeta, con los datos y resultados. |
| 2 | Calcula y muestra velocidad orbital, período y aceleración centripeta con los parámetros actuales. |
| 3 | Pide la duración del pulso (0,1 a 600 s) y calcula velocidad lateral y desviación. |
| 4 | Submenú para cambiar la altura (160.000 a 2.000.000 m) y la masa (1.000 a 200.000 kg), o restaurar los valores originales. Al cambiar la altura se recalcula `r = RT + h`. |
| 5 | Abre una ventana (Raylib) con la órbita animada y un panel de telemetría. `ESC` vuelve al menú de la ventana; cerrarla regresa al menú de consola. |
| 0 | Sale del programa (pide confirmación). |

### Validaciones

Todas las entradas pasan por `validaciones.c`:

- Se rechazan letras, símbolos, entradas vacías y texto mezclado con números (por ejemplo `5abc`).
- Se controla que el valor esté dentro del rango permitido y, si no lo está, se vuelve a pedir.
- Se limpia el buffer de entrada para no arrastrar caracteres a la lectura siguiente.
- Si se cierra la entrada estándar, el programa termina sin quedar en un bucle infinito.
- El punto decimal es `.` (por ejemplo `0.5`).

---

## 4. Estructura del repositorio

```
.
├── README.md
├── Makefile
├── .gitignore
├── include/
│   ├── analisis.h
│   ├── fisica.h
│   ├── interfaz.h
│   ├── simulacion.h
│   └── validaciones.h
├── src/
│   ├── main.c
│   ├── analisis.c
│   ├── fisica.c
│   ├── interfaz.c
│   ├── simulacion.c
│   └── validaciones.c
└── docs/
    └── calculos_fisicos.md
```

| Módulo | Responsabilidad |
|---|---|
| `main.c` | Menú principal, submenú de parámetros y coordinación del programa. |
| `fisica.c/.h` | Estructura `Mision` y cálculo de velocidad orbital, período y aceleración centrípeta. |
| `simulacion.c/.h` | Estructura `ResultadoManiobra`, `simularManiobraLateral` e `inicializarMision`. |
| `analisis.c/.h` | Análisis de fuerzas (gravedad = centrípeta) y análisis del pulso lateral. |
| `validaciones.c/.h` | Lectura segura de enteros, reales y sí/no; pausa, limpieza de pantalla y mensajes. |
| `interfaz.c/.h` | Ventana gráfica con Raylib: pantalla de inicio, órbita animada y panel de telemetría. |
| `docs/calculos_fisicos.md` | Desarrollo de las ecuaciones y resultados de referencia. |

### Estructuras de datos y punteros

- `Mision` agrupa los datos de la misión (`MT`, `RT`, `h`, `masaNave`, `G`, `r`).
- `ResultadoManiobra` agrupa el resultado de un pulso (`aceleracionLateral`, `duracion`,
  `velocidadLateral`, `desplazamiento`).
- Las funciones reciben la misión por puntero (`const Mision *` para solo leerla y
  `Mision *` cuando deben modificarla, como en el submenú de parámetros).

---

## 5. Compilación y ejecución

### Requisitos

- Compilador **GCC**.
- Biblioteca gráfica **[Raylib](https://www.raylib.com/)** instalada.
- En Windows: el instalador oficial de Raylib incluye el compilador y las herramientas
  (w64devkit). También funciona MSYS2.

### Con Makefile

```bash
make         # compila
make run     # compila y ejecuta
make clean   # borra el ejecutable
```

En Windows, si Raylib no está en `C:/raylib/raylib/src`, hay que cambiar la variable
`RAYLIB` al inicio del `Makefile`.

### Sin Makefile

**Windows:**
```bash
gcc -std=c11 -Wall -Wextra -Wpedantic -Iinclude -IC:/raylib/raylib/src src/*.c -o simulador.exe -LC:/raylib/raylib/src -lraylib -lopengl32 -lgdi32 -lwinmm -lm
```

**Linux:**
```bash
gcc -std=c11 -Wall -Wextra -Wpedantic -Iinclude src/*.c -o simulador -lraylib -lGL -lm -lpthread -ldl -lrt -lX11
```

### Ejecución

```bash
./simulador          # Linux
simulador.exe        # Windows
```

> Sin Raylib se puede compilar y probar la parte de consola reemplazando `src/interfaz.c`
> por una función vacía `iniciarInterfaz`. La opción 5 no abriría la ventana.

---

## 6. Control de versiones

El trabajo se organizó con ramas y Pull Requests:

- `main`: versión final de la entrega.
- `develop`: integración del trabajo del equipo.
- `feature/menu`: menú, validaciones y pulso lateral (integrada por Pull Request).

Cada integrante realizó sus commits con su propia cuenta de GitHub, con mensajes que
describen el cambio.

---

## 7. Registro de uso de Inteligencia Artificial

### Ignacio Perez Gudiño (`Nacho12pg`)

**Herramienta:** Claude (Anthropic).
**Para qué se usó:**
- Ayuda con el diseño y código del menú principal de consola (`main.c`), funciones de validación de entrada, revisión de `analizarPulsoLateralDinamico`.
- Explicaciones de Git y GitHub, y ayuda para redactar los mensajes de commit y este README.

### Oriana Morcillo (`OrianaMM`)

**Herramienta:** Claude (Anthropic).
**Para qué se usó:**
- Como consulta, para entender algunas funciones de C y así poder modificarlas.

### Juan José Maciel (`juanjomaciel`)

**Herramienta:** Claude (Anthropic).
**Para qué se usó:**
- Estructura inicial del repositorio (carpetas, ramas y archivos base).
- Como consulta, para entender algunas funciones de C y así poder modificarlas.
