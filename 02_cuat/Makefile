CC = gcc
CFLAGS = -Wall -Wextra -std=c11
LDFLAGS = -lpthread

# Nombres de los ejecutables
SERVER = servidor
CONTROLLER = agregar_log

# Archivos fuente
SERVER_SRC = servidor.c
CONTROLLER_SRC = agregar_log.c

# Archivos objeto
SERVER_OBJ = $(SERVER_SRC:.c=.o)
CONTROLLER_OBJ = $(CONTROLLER_SRC:.c=.o)

.PHONY: all clean server controller help

all: $(SERVER) $(CONTROLLER)

$(SERVER): $(SERVER_OBJ)
	$(CC) $(CFLAGS) -o $@ $^ $(LDFLAGS)

$(CONTROLLER): $(CONTROLLER_OBJ)
	$(CC) $(CFLAGS) -o $@ $^ $(LDFLAGS)

%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

clean:
	rm -f $(SERVER) $(CONTROLLER) *.o datos_http.txt datos_http.tmp

help:
	@echo "Makefile para compilar el sistema de control de acceso"
	@echo ""
	@echo "Targets disponibles:"
	@echo "  all       - Compila servidor y controlador (por defecto)"
	@echo "  server    - Compila solo el servidor web"
	@echo "  controller - Compila solo el controlador GPIO"
	@echo "  clean     - Elimina archivos compilados y temporales"
	@echo "  help      - Muestra esta ayuda"
	@echo ""
	@echo "Uso:"
	@echo "  1. make                    # Compilar todo"
	@echo "  2. ./servidor 8080         # Ejecutar servidor en puerto 8080"
	@echo "  3. ./agregar_log           # Ejecutar controlador (en otra terminal)"

server: $(SERVER)

controller: $(CONTROLLER)

