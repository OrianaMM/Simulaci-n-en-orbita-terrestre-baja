# Makefile - Simulador Artemis (LEO)
# Uso:  make        -> compila el proyecto
#       make run    -> compila y ejecuta
#       make clean  -> borra el ejecutable

CC      = gcc
CFLAGS  = -std=c11 -Wall -Wextra -Wpedantic -Iinclude
SRC     = $(wildcard src/*.c)
TARGET  = simulador

ifeq ($(OS),Windows_NT)
    # Windows (MSYS2 / w64devkit / instalador de Raylib).
    # Si Raylib esta en otra carpeta, cambiar esta ruta.
    RAYLIB  = C:/raylib/raylib/src
    CFLAGS += -I$(RAYLIB)
    LDFLAGS = -L$(RAYLIB) -lraylib -lopengl32 -lgdi32 -lwinmm -lm
    TARGET  = simulador.exe
else
    # Linux
    LDFLAGS = -lraylib -lGL -lm -lpthread -ldl -lrt -lX11
endif

all: $(TARGET)

$(TARGET): $(SRC) $(wildcard include/*.h)
	$(CC) $(CFLAGS) $(SRC) -o $(TARGET) $(LDFLAGS)

run: $(TARGET)
	./$(TARGET)

clean:
	rm -f simulador simulador.exe

.PHONY: all run clean
