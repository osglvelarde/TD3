# Sistema de Control de Acceso - Guía de Prueba

Este sistema consta de tres componentes principales:
1. **servidor.c** - Servidor web HTTP
2. **agregar_log.c** - Controlador GPIO y logger
3. **gpio-td3-driver.c** - Driver del kernel Linux

## Requisitos Previos

- Compilador GCC
- Linux con soporte para módulos del kernel (para el driver)
- Permisos de root (para cargar el driver)

## Compilación

### 1. Compilar programas de usuario (servidor y controlador)

```bash
cd 02_cuat
make
```

Esto compilará:
- `servidor` - Servidor web
- `agregar_log` - Controlador GPIO

### 2. Compilar el driver del kernel (opcional, requiere hardware real o emulación)

```bash
# Instalar headers del kernel (si no están instalados)
# En Ubuntu/Debian:
sudo apt-get install linux-headers-$(uname -r)

# Compilar el driver
make -f Makefile.driver

# Cargar el driver (requiere root)
sudo insmod gpio-td3-driver.ko
```

## Ejecución

### Opción 1: Prueba sin hardware (simulación)

El sistema puede probarse parcialmente sin el driver del kernel:

1. **Iniciar el servidor web:**
```bash
./servidor 8080
```

2. **En otra terminal, iniciar el controlador:**
```bash
./agregar_log
```

3. **Acceder al servidor web:**
   - Abrir navegador en: `http://localhost:8080`
   - Agregar/eliminar códigos desde la interfaz web

**Nota:** Sin el driver del kernel, el controlador no podrá leer del teclado físico, pero el servidor web funcionará completamente.

### Opción 2: Prueba completa con hardware

1. **Cargar el driver:**
```bash
sudo insmod gpio-td3-driver.ko
# Verificar que se creó /dev/gpio_td3
ls -l /dev/gpio_td3
```

2. **Iniciar el servidor:**
```bash
./servidor 8080
```

3. **Iniciar el controlador (en otra terminal):**
```bash
./agregar_log
```

4. **Probar el sistema:**
   - Ingresar códigos en el teclado físico (formato: NNNN*)
   - Ver los logs en el navegador web
   - Agregar/eliminar códigos desde la web

## Estructura de Archivos

- `datos_http.txt` - Archivo HTML compartido (códigos válidos + logs)
- `datos_http.tmp` - Archivo temporal (se crea automáticamente)

## Limpieza

```bash
make clean                    # Limpiar programas compilados
make -f Makefile.driver clean # Limpiar driver
sudo rmmod gpio-td3-driver    # Descargar driver del kernel
```

## Solución de Problemas

### Error: "Error en semget"
- El servidor debe ejecutarse primero para crear el semáforo
- Si hay un semáforo huérfano: `ipcrm -S <semid>`

### Error: "No se puede abrir /dev/gpio_td3"
- El driver no está cargado: `sudo insmod gpio-td3-driver.ko`
- Verificar permisos: `sudo chmod 666 /dev/gpio_td3`

### Error al compilar el driver
- Instalar headers: `sudo apt-get install linux-headers-$(uname -r)`
- Verificar que estás en un sistema Linux

## Notas

- El servidor usa semáforos System V para sincronización
- El archivo `datos_http.txt` se actualiza automáticamente
- Los logs se limitan a 10 entradas (se borra el más antiguo)
- El servidor se detiene con Ctrl+C y limpia el semáforo automáticamente

