# Guía de repaso de Bash — 1.º DAM

> **Formato recomendado:** abre este archivo en Visual Studio Code y utiliza `Ctrl + Shift + V` para ver la vista previa de Markdown.  
> Los comandos están preparados para Ubuntu / Killercoda con Bash.

---

## Índice

1. [Conceptos básicos de la terminal](#1-conceptos-básicos-de-la-terminal)
2. [Chuleta de comandos](#2-chuleta-de-comandos)
3. [Operadores y símbolos](#3-operadores-y-símbolos)
4. [Variables y parámetros](#4-variables-y-parámetros)
5. [Condicionales](#5-condicionales)
6. [Bucles y contadores](#6-bucles-y-contadores)
7. [Ejemplo completo: organización de una empresa](#7-ejemplo-completo-organización-de-una-empresa)
8. [Ejemplo completo: búsqueda y consulta de archivos](#8-ejemplo-completo-búsqueda-y-consulta-de-archivos)
9. [Scripts resueltos de la batería](#9-scripts-resueltos-de-la-batería)
10. [Cómo crear, guardar y ejecutar scripts](#10-cómo-crear-guardar-y-ejecutar-scripts)
11. [Errores habituales](#11-errores-habituales)
12. [Resumen final para memorizar](#12-resumen-final-para-memorizar)

---

# 1. Conceptos básicos de la terminal

La **terminal** permite escribir órdenes para que Linux las ejecute.

| Concepto | Significado |
|---|---|
| Terminal | Programa donde escribimos comandos |
| Comando | Orden que ejecuta una acción |
| Directorio | Carpeta |
| Archivo | Documento que contiene información |
| Ruta | Ubicación de un archivo o carpeta |
| Script | Archivo que contiene órdenes de Bash |
| Bash | Intérprete que ejecuta comandos y scripts |

### Rutas importantes

| Expresión | Significado |
|---|---|
| `~` | Directorio personal del usuario |
| `/` | Directorio raíz de Linux |
| `.` | Directorio actual |
| `..` | Directorio padre |
| `./script.sh` | Ejecutar un script situado en el directorio actual |

Ejemplo:

```bash
cd ~/Documentos
```

Cambia al directorio `Documentos` que está dentro de tu carpeta personal.

---

# 2. Chuleta de comandos

## 2.1. Moverse por directorios

| Comando | Para qué sirve | Ejemplo |
|---|---|---|
| `pwd` | Muestra la ruta actual | `pwd` |
| `ls` | Lista archivos y carpetas | `ls` |
| `ls -l` | Lista con información detallada | `ls -l` |
| `ls -a` | Incluye archivos ocultos | `ls -a` |
| `cd carpeta` | Entra en una carpeta | `cd documentos` |
| `cd ..` | Sube al directorio padre | `cd ..` |
| `cd ~` | Va al directorio personal | `cd ~` |
| `cd /` | Va a la raíz del sistema | `cd /` |

**Ejemplo práctico:**

```bash
pwd
ls
cd Documentos
pwd
cd ..
```

Primero vemos dónde estamos, listamos el contenido, entramos en `Documentos`, comprobamos la ruta y volvemos a la carpeta anterior.

## 2.2. Crear archivos y directorios

| Comando | Para qué sirve | Ejemplo |
|---|---|---|
| `mkdir carpeta` | Crea una carpeta | `mkdir empresa` |
| `mkdir -p ruta` | Crea una ruta completa | `mkdir -p empresa/documentos` |
| `touch archivo.txt` | Crea un archivo vacío | `touch clientes.txt` |
| `nano archivo.txt` | Abre un archivo para editarlo | `nano clientes.txt` |

**Crear varias carpetas de una vez:**

```bash
mkdir -p empresa/{documentos,informes,copias,temporal}
```

Crea las cuatro carpetas dentro de `empresa`.

**Crear varios archivos de una vez:**

```bash
touch empresa/documentos/{clientes.txt,empleados.txt,proveedores.txt}
```

## 2.3. Mostrar y escribir contenido

| Comando / operador | Para qué sirve | Ejemplo |
|---|---|---|
| `cat archivo.txt` | Muestra todo el archivo | `cat clientes.txt` |
| `echo "texto"` | Muestra un texto | `echo "Hola"` |
| `>` | Escribe sobrescribiendo el contenido | `echo "Hola" > saludo.txt` |
| `>>` | Añade texto al final | `echo "Adiós" >> saludo.txt` |

**Diferencia importante:**

```bash
echo "Primera línea" > ejemplo.txt
echo "Segunda línea" >> ejemplo.txt
```

El primer comando crea el archivo o sustituye su contenido. El segundo añade otra línea sin borrar la primera.

## 2.4. Copiar, mover, renombrar y eliminar

| Comando | Para qué sirve | Ejemplo |
|---|---|---|
| `cp origen destino` | Copia un archivo | `cp a.txt copias/` |
| `cp -r origen destino` | Copia una carpeta y su contenido | `cp -r empresa copia_empresa` |
| `mv origen destino` | Mueve un archivo o carpeta | `mv a.txt informes/` |
| `mv viejo nuevo` | Renombra un archivo | `mv a.txt antiguo.txt` |
| `rm archivo` | Elimina un archivo | `rm prueba.txt` |
| `rmdir carpeta` | Elimina una carpeta vacía | `rmdir temporal` |
| `rm -r carpeta` | Elimina una carpeta y su contenido | `rm -r pruebas` |

> **Cuidado:** `rm` elimina archivos. Comprueba la ruta antes de ejecutarlo. No uses `rm -r` sobre carpetas importantes.

## 2.5. Buscar archivos y carpetas

| Comando | Para qué sirve | Ejemplo |
|---|---|---|
| `find ruta` | Busca dentro de una ruta | `find ~/datos` |
| `find ruta -type f` | Busca solo archivos | `find ~/datos -type f` |
| `find ruta -type d` | Busca solo directorios | `find ~/datos -type d` |
| `find ruta -name "*.txt"` | Busca archivos `.txt` | `find ~/datos -name "*.txt"` |
| `find ruta -type f -name "*.txt"` | Busca archivos `.txt`, no carpetas | `find ~/datos -type f -name "*.txt"` |

**Ejemplo:**

```bash
find ~/datos_busqueda -type f -name "*.txt"
```

Busca todos los archivos terminados en `.txt`, también dentro de subdirectorios.

## 2.6. Buscar palabras dentro de archivos

| Comando | Para qué sirve | Ejemplo |
|---|---|---|
| `grep "texto" archivo` | Busca un texto | `grep "Bash" bash.txt` |
| `grep -i "texto" archivo` | Busca sin distinguir mayúsculas | `grep -i "bash" bash.txt` |
| `grep -n "texto" archivo` | Muestra también el número de línea | `grep -n "Bash" bash.txt` |
| `grep -r "texto" carpeta` | Busca dentro de archivos de una carpeta y subcarpetas | `grep -r "Bash" datos/` |
| `grep -F "texto" archivo` | Busca el texto literalmente | `grep -F "a.b" archivo.txt` |
| `grep --color=always "texto" archivo` | Resalta las coincidencias | `grep --color=always "Bash" bash.txt` |

**Importante:** por defecto `grep` distingue mayúsculas y minúsculas.

```bash
grep "Bash" bash.txt
grep "BASH" bash.txt
```

Son búsquedas diferentes. Si no encuentra la palabra, normalmente no muestra ninguna línea.

## 2.7. Consultar líneas y contar

| Comando | Para qué sirve | Ejemplo |
|---|---|---|
| `wc -l archivo` | Cuenta líneas | `wc -l notas.txt` |
| `head archivo` | Muestra las primeras 10 líneas | `head notas.txt` |
| `head -n 1 archivo` | Muestra la primera línea | `head -n 1 notas.txt` |
| `head -n 2 archivo` | Muestra las dos primeras líneas | `head -n 2 notas.txt` |
| `tail archivo` | Muestra las últimas 10 líneas | `tail notas.txt` |
| `tail -n 1 archivo` | Muestra la última línea | `tail -n 1 notas.txt` |
| `tail -n 2 archivo` | Muestra las dos últimas líneas | `tail -n 2 notas.txt` |

**Ejemplo:**

```bash
wc -l scripts.txt
head -n 2 scripts.txt
tail -n 1 scripts.txt
```

## 2.8. Permisos y ejecución

| Comando | Para qué sirve | Ejemplo |
|---|---|---|
| `chmod +x archivo.sh` | Añade permiso de ejecución | `chmod +x prueba.sh` |
| `./archivo.sh` | Ejecuta el script actual | `./prueba.sh` |
| `bash archivo.sh` | Ejecuta el script con Bash | `bash prueba.sh` |
| `sudo comando` | Ejecuta un comando con permisos de administrador | `sudo apt install tree` |

## 2.9. Otros comandos útiles

| Comando | Para qué sirve | Ejemplo |
|---|---|---|
| `tree` | Muestra carpetas en forma de árbol | `tree empresa` |
| `basename ruta` | Devuelve el nombre final de una ruta | `basename /home/ana/a.txt` |
| `clear` | Limpia la pantalla | `clear` |
| `man comando` | Abre el manual de un comando | `man grep` |

---

# 3. Operadores y símbolos

| Símbolo | Significado | Ejemplo |
|---|---|---|
| `>` | Redirige y sobrescribe | `echo hola > a.txt` |
| `>>` | Redirige y añade al final | `echo hola >> a.txt` |
| `<` | Usa un archivo como entrada | `wc -l < a.txt` |
| `*` | Representa cualquier conjunto de caracteres | `*.txt` |
| `~` | Carpeta personal | `cd ~` |
| `$` | Accede al valor de una variable | `echo "$nombre"` |
| `#` | En un script, inicia un comentario | `# Esto es un comentario` |
| `;` | Separa órdenes | `pwd; ls` |
| `&&` | Ejecuta lo siguiente si lo anterior funciona | `mkdir prueba && cd prueba` |
| `!` | Niega una condición | `[ ! -f archivo.txt ]` |
| `{ }` | Agrupa alternativas o instrucciones | `mkdir -p datos/{a,b}` |
| `$( )` | Ejecuta un comando y utiliza su resultado | `$(basename "$ruta")` |
| `$(( ))` | Realiza operaciones aritméticas | `$((contador + 1))` |

---

# 4. Variables y parámetros

## 4.1. Variables normales

Una variable almacena información.

```bash
nombre="Ana"
edad=20

echo "$nombre"
echo "$edad"
```

Resultado:

```text
Ana
20
```

**Regla:** no se ponen espacios alrededor del `=` al asignar una variable.

Correcto:

```bash
nombre="Ana"
```

Incorrecto:

```bash
nombre = "Ana"
```

## 4.2. Parámetros de un script

Si ejecutamos:

```bash
./saludo.sh Ana 20
```

| Variable | Contenido |
|---|---|
| `$0` | Nombre o ruta del script |
| `$1` | Ana |
| `$2` | 20 |
| `$#` | 2, cantidad de parámetros |
| `$@` | Todos los parámetros |

Ejemplo de script:

```bash
#!/bin/bash

echo "Script: $0"
echo "Primer parámetro: $1"
echo "Segundo parámetro: $2"
echo "Cantidad de parámetros: $#"
echo "Todos los parámetros: $@"
```

## 4.3. Contar parámetros

```bash
if [ $# -ne 2 ]; then
    echo "Error: introduce dos parámetros"
    exit 1
fi
```

- `$#`: cantidad recibida.
- `-ne`: diferente.
- `2`: cantidad que esperamos.
- `exit 1`: termina indicando error.

---

# 5. Condicionales

Los condicionales permiten ejecutar unas instrucciones u otras según se cumpla una condición.

## 5.1. Estructura básica

```bash
if [ condicion ]; then
    echo "Se cumple"
else
    echo "No se cumple"
fi
```

- `if`: comienza la condición.
- `then`: instrucciones si se cumple.
- `else`: instrucciones si no se cumple.
- `fi`: termina el condicional.

## 5.2. Comparaciones numéricas

| Operador | Significado |
|---|---|
| `-eq` | Igual |
| `-ne` | Diferente |
| `-gt` | Mayor que |
| `-lt` | Menor que |
| `-ge` | Mayor o igual |
| `-le` | Menor o igual |

Ejemplo:

```bash
numero=15

if [ "$numero" -gt 10 ]; then
    echo "Es mayor que 10"
else
    echo "Es 10 o menor"
fi
```

## 5.3. Comprobar archivos y directorios

| Condición | Significado |
|---|---|
| `[ -f "$ruta" ]` | Existe y es un archivo normal |
| `[ -d "$ruta" ]` | Existe y es un directorio |
| `[ -e "$ruta" ]` | Existe una ruta |
| `[ -r "$ruta" ]` | Se puede leer |
| `[ -w "$ruta" ]` | Se puede escribir |
| `[ -x "$ruta" ]` | Se puede ejecutar |

Ejemplo: comprobar que un archivo existe.

```bash
if [ -f "clientes.txt" ]; then
    echo "El archivo existe"
else
    echo "El archivo no existe"
fi
```

Ejemplo: comprobar que NO existe o no es un archivo normal.

```bash
if [ ! -f "clientes.txt" ]; then
    echo "No existe un archivo válido en esa ruta"
fi
```

## 5.4. Comparar textos

| Operador | Significado |
|---|---|
| `=` | Los textos son iguales |
| `!=` | Los textos son diferentes |
| `-z "$variable"` | El texto está vacío |
| `-n "$variable"` | El texto no está vacío |

Ejemplo:

```bash
nombre="Ana"

if [ "$nombre" = "Ana" ]; then
    echo "El nombre es Ana"
fi
```

---

# 6. Bucles y contadores

## 6.1. Bucle FOR

Se utiliza para recorrer una lista de elementos.

```bash
for archivo in *.txt
do
    echo "$archivo"
done
```

Si hay tres archivos `.txt`, el bucle se ejecuta tres veces, una por cada archivo.

## 6.2. Bucle WHILE

Se repite mientras la condición sea verdadera.

```bash
contador=1

while [ "$contador" -le 5 ]
do
    echo "$contador"
    contador=$((contador + 1))
done
```

Resultado:

```text
1
2
3
4
5
```

## 6.3. Contadores

Inicializar:

```bash
contador=0
```

Sumar uno:

```bash
contador=$((contador + 1))
```

Restar uno:

```bash
contador=$((contador - 1))
```

Mostrar:

```bash
echo "$contador"
```

## 6.4. Recorrer archivos de una carpeta

```bash
for archivo in "$directorio"/*.txt
do
    echo "Archivo: $archivo"
done
```

- `directorio`: variable con la ruta.
- `*.txt`: selecciona los archivos que terminan en `.txt`.
- `archivo`: variable que va tomando cada ruta encontrada.

---

# 7. Ejemplo completo: organización de una empresa

Este ejemplo reúne `mkdir`, `touch`, `echo`, `cp`, `mv`, `cat` y `tree`.

## Objetivo

Crear esta estructura:

```text
empresa/
├── documentos/
│   ├── clientes.txt
│   └── proveedores_antiguos.txt
├── informes/
│   └── empleados.txt
├── copias/
│   └── clientes.txt
└── temporal/
```

## Paso 1. Crear las carpetas

```bash
mkdir -p ~/empresa/{documentos,informes,copias,temporal}
```

## Paso 2. Crear los archivos

```bash
touch ~/empresa/documentos/{clientes.txt,empleados.txt,proveedores.txt}
```

## Paso 3. Escribir los clientes

```bash
echo "Cliente: Ana López" > ~/empresa/documentos/clientes.txt
echo "Cliente: Luis García" >> ~/empresa/documentos/clientes.txt
echo "Cliente: Marta Sánchez" >> ~/empresa/documentos/clientes.txt
```

## Paso 4. Copiar clientes

```bash
cp ~/empresa/documentos/clientes.txt ~/empresa/copias/
```

## Paso 5. Mover empleados

```bash
mv ~/empresa/documentos/empleados.txt ~/empresa/informes/
```

## Paso 6. Renombrar proveedores

```bash
mv ~/empresa/documentos/proveedores.txt ~/empresa/documentos/proveedores_antiguos.txt
```

## Paso 7. Consultar el contenido y la estructura

```bash
cat ~/empresa/documentos/clientes.txt
tree ~/empresa
```

---

# 8. Ejemplo completo: búsqueda y consulta de archivos

Este ejemplo reúne `mkdir`, `touch`, `echo`, `find`, `grep`, `wc`, `head` y `tail`.

## Paso 1. Preparar las carpetas

```bash
mkdir -p ~/datos_busqueda/subcarpeta
```

## Paso 2. Crear los archivos

```bash
touch ~/datos_busqueda/{bash.txt,scripts.txt,linux.txt,errores.txt}
touch ~/datos_busqueda/subcarpeta/extra.txt
```

## Paso 3. Introducir información

```bash
echo "Estoy aprendiendo Bash" > ~/datos_busqueda/bash.txt
echo "BASH es importante" >> ~/datos_busqueda/bash.txt

echo "Los scripts automatizan tareas" > ~/datos_busqueda/scripts.txt
echo "Un script utiliza comandos" >> ~/datos_busqueda/scripts.txt

echo "Linux es un sistema operativo" > ~/datos_busqueda/linux.txt
echo "Ubuntu utiliza Linux" >> ~/datos_busqueda/linux.txt

echo "Error de conexión" > ~/datos_busqueda/errores.txt
echo "Error de permisos" >> ~/datos_busqueda/errores.txt

echo "Archivo adicional" > ~/datos_busqueda/subcarpeta/extra.txt
```

## Paso 4. Buscar archivos `.txt`

```bash
find ~/datos_busqueda -type f -name "*.txt"
```

## Paso 5. Buscar palabras

```bash
grep "Bash" ~/datos_busqueda/bash.txt
grep "BASH" ~/datos_busqueda/bash.txt
grep "Java" ~/datos_busqueda/bash.txt
```

La tercera búsqueda no mostrará coincidencias si Java no está escrito en el archivo.

## Paso 6. Contar líneas

```bash
wc -l ~/datos_busqueda/scripts.txt
wc -l ~/datos_busqueda/linux.txt
```

## Paso 7. Mostrar líneas concretas

```bash
head -n 1 ~/datos_busqueda/errores.txt
head -n 2 ~/datos_busqueda/scripts.txt
tail -n 2 ~/datos_busqueda/bash.txt
tail -n 1 ~/datos_busqueda/errores.txt
```

---

# 9. Scripts resueltos de la batería

> Para cada script: crea el archivo con `nano`, escribe el código, guarda y dale permiso de ejecución con `chmod +x`.

## Ejercicio 5. `comprobar.sh`

**Qué tiene que hacer:** recibir dos parámetros, comprobar que el segundo existe como archivo y buscar dentro la palabra indicada.

```bash
#!/bin/bash

# 1. Comprobar el número de parámetros
if [ $# -ne 2 ]; then
    echo "Error: debes introducir dos parámetros"
    exit 1
fi

# 2. Guardar los parámetros
archivo="$1"
palabra="$2"

# 3. Comprobar que existe y es un archivo
if [ ! -f "$archivo" ]; then
    echo "Error: el archivo no existe"
    exit 1
fi

# 4. Mostrar el contenido
echo "Contenido del archivo:"
cat "$archivo"

# 5. Buscar la palabra
echo "Buscando: $palabra"
grep -F -- "$palabra" "$archivo"

# 6. Informar si no se encontró
if [ $? -eq 1 ]; then
    echo "La palabra no aparece en el archivo"
fi
```

### Explicación

| Parte | Función |
|---|---|
| `$# -ne 2` | Comprueba que hay dos parámetros |
| `$1` | Guarda la ruta del archivo |
| `$2` | Guarda la palabra |
| `-f` | Comprueba que existe un archivo normal |
| `!` | Niega la condición |
| `cat` | Muestra el contenido |
| `grep -F` | Busca el texto literalmente |
| `$?` | Guarda el código de salida del último comando |
| `-eq 1` | Comprueba si `grep` no encontró coincidencias |

**Nota:** `grep` devuelve `0` si encuentra coincidencias, `1` si no encuentra ninguna y `2` si ocurre un error. La comprobación de `$?` de este ejemplo identifica el caso sin coincidencias.

### Crear, ejecutar y probar

```bash
nano comprobar.sh
chmod +x comprobar.sh

./comprobar.sh datos_busqueda/bash.txt Bash
./comprobar.sh
./comprobar.sh archivo.txt
./comprobar.sh a.txt Hola Extra
./comprobar.sh noexiste.txt Hola
```

## Ejercicio 6. `informacion.sh`

**Qué tiene que hacer:** recibir una ruta, comprobar el archivo y mostrar su nombre, contenido y número de líneas.

```bash
#!/bin/bash

# 1. Comprobar que hay un parámetro
if [ $# -ne 1 ]; then
    echo "Error: debes introducir una ruta"
    exit 1
fi

# 2. Guardar la ruta
archivo="$1"

# 3. Comprobar que es un archivo existente
if [ ! -f "$archivo" ]; then
    echo "Error: el archivo no existe"
    exit 1
fi

# 4. Mostrar el nombre
echo "Nombre del archivo:"
basename "$archivo"

# 5. Mostrar el contenido
echo "Contenido:"
cat "$archivo"

# 6. Mostrar el número de líneas
echo "Número de líneas:"
wc -l < "$archivo"
```

### Explicación

| Parte | Función |
|---|---|
| `$# -ne 1` | Exige un parámetro |
| `$1` | Guarda la ruta |
| `-f` | Comprueba que sea un archivo |
| `basename` | Extrae el nombre del archivo |
| `cat` | Muestra todo el contenido |
| `wc -l` | Cuenta las líneas |
| `<` | Pasa el contenido del archivo a `wc` |

### Ejecutar

```bash
nano informacion.sh
chmod +x informacion.sh
./informacion.sh datos_busqueda/bash.txt
```

## Ejercicio 7. `inventario.sh`

**Qué tiene que hacer:** recibir un directorio y recorrer sus archivos `.txt` directamente, mostrando nombre, líneas, primera línea y última línea. Al final, mostrar el total.

```bash
#!/bin/bash

# 1. Comprobar que hay un parámetro
if [ $# -ne 1 ]; then
    echo "Error: debes introducir un directorio"
    exit 1
fi

# 2. Guardar el directorio
directorio="$1"

# 3. Comprobar que existe y es un directorio
if [ ! -d "$directorio" ]; then
    echo "Error: el directorio no existe"
    exit 1
fi

# 4. Inicializar contador
contador=0

# 5. Recorrer los archivos txt directamente
for archivo in "$directorio"/*.txt
do
    echo "------------------------"

    echo "Nombre: $(basename "$archivo")"

    echo "Número de líneas:"
    wc -l < "$archivo"

    echo "Primera línea:"
    head -n 1 "$archivo"

    echo "Última línea:"
    tail -n 1 "$archivo"

    # 6. Sumar uno al contador
    contador=$((contador + 1))
done

# 7. Mostrar el total
echo "------------------------"
echo "Total de archivos: $contador"
```

### Explicación

| Parte | Función |
|---|---|
| `$# -ne 1` | Comprueba un parámetro |
| `-d` | Comprueba que la ruta sea un directorio |
| `contador=0` | Inicializa el contador |
| `for` | Inicia el bucle |
| `in` | Indica qué elementos recorrer |
| `*.txt` | Selecciona archivos `.txt` |
| `do` | Comienza las instrucciones repetidas |
| `basename` | Muestra el nombre |
| `wc -l` | Cuenta las líneas |
| `head -n 1` | Muestra la primera línea |
| `tail -n 1` | Muestra la última línea |
| `$((contador + 1))` | Incrementa el contador |
| `done` | Termina el bucle |

### Ejecutar

```bash
nano inventario.sh
chmod +x inventario.sh
./inventario.sh datos_busqueda
```

**Importante:** el enunciado permite suponer que hay al menos un archivo `.txt` directamente en el directorio.

## Ejercicio 8. `inventario_busqueda.sh`

**Qué tiene que hacer:** recibir un directorio y una palabra. Recorrer sus archivos `.txt` y mostrar nombre, primera línea, última línea y coincidencias resaltadas en rojo.

```bash
#!/bin/bash

# 1. Comprobar que hay dos parámetros
if [ $# -ne 2 ]; then
    echo "Error: introduce un directorio y una palabra"
    exit 1
fi

# 2. Guardar los parámetros
directorio="$1"
palabra="$2"

# 3. Comprobar el directorio
if [ ! -d "$directorio" ]; then
    echo "Error: el directorio no existe"
    exit 1
fi

# 4. Inicializar contador
contador=0

# 5. Recorrer archivos txt
for archivo in "$directorio"/*.txt
do
    echo "------------------------"

    echo "Archivo: $(basename "$archivo")"

    echo "Primera línea:"
    head -n 1 "$archivo"

    echo "Última línea:"
    tail -n 1 "$archivo"

    echo "Coincidencias:"
    grep --color=always -F -- "$palabra" "$archivo"

    # 6. Incrementar contador
    contador=$((contador + 1))
done

# 7. Mostrar el total
echo "------------------------"
echo "Total de archivos procesados: $contador"
```

### Explicación de lo nuevo

| Instrucción | Función |
|---|---|
| `$1` | Directorio |
| `$2` | Palabra que se busca |
| `grep` | Busca coincidencias |
| `--color=always` | Resalta las coincidencias |
| `-F` | Busca texto literal |
| `contador=$((contador + 1))` | Cuenta archivos procesados |

### Ejecutar

```bash
nano inventario_busqueda.sh
chmod +x inventario_busqueda.sh
./inventario_busqueda.sh datos_busqueda Bash
```

---

# 10. Cómo crear, guardar y ejecutar scripts

Este proceso es el mismo para los cuatro ejercicios de programación.

### Paso 1. Crear el archivo

```bash
nano nombre.sh
```

### Paso 2. Escribir el código

Empieza normalmente con:

```bash
#!/bin/bash
```

Después escribe las instrucciones.

### Paso 3. Guardar en Nano

| Tecla | Acción |
|---|---|
| `Ctrl + O` | Guardar |
| `Enter` | Confirmar nombre |
| `Ctrl + X` | Salir |

### Paso 4. Dar permisos

```bash
chmod +x nombre.sh
```

### Paso 5. Ejecutar

```bash
./nombre.sh
```

Si el script necesita parámetros, se escriben después del nombre:

```bash
./nombre.sh parametro1 parametro2
```

También puedes ejecutarlo directamente con Bash:

```bash
bash nombre.sh parametro1 parametro2
```

---

# 11. Errores habituales

| Error | Causa | Solución |
|---|---|---|
| `Permission denied` | No tiene permiso de ejecución | `chmod +x script.sh` |
| `No such file or directory` | La ruta no existe o está mal escrita | Comprueba con `ls` o `pwd` |
| `command not found` | El comando no está instalado o está mal escrito | Revisa el nombre del comando |
| `[: missing ]` | Falta un espacio o un corchete | Escribe correctamente `[ condición ]` |
| Variable vacía | Se ha escrito mal el nombre | Comprueba `$1`, `$2`, etc. |
| No aparece una coincidencia | La palabra no está en el archivo o cambia alguna mayúscula | Comprueba el contenido |
| El contador no aumenta | La suma está mal escrita o fuera del bucle | Usa `contador=$((contador + 1))` dentro del bucle |

**Recuerda:** en Bash los espacios son importantes.

Correcto:

```bash
if [ "$numero" -eq 5 ]; then
```

Incorrecto:

```bash
if ["$numero"-eq 5];then
```

---

# 12. Resumen final para memorizar

## Comandos fundamentales

```bash
pwd
ls
cd
mkdir
mkdir -p
touch
nano
cat
echo
cp
mv
rm
tree
find
grep
wc -l
head -n 1
tail -n 1
basename
chmod +x
```

## Estructura de un condicional

```bash
if [ condicion ]; then
    instrucciones
else
    otras_instrucciones
fi
```

## Estructura de un FOR

```bash
for archivo in *.txt
do
    echo "$archivo"
done
```

## Estructura de un WHILE

```bash
while [ condicion ]
do
    instrucciones
done
```

## Parámetros

```bash
$0    # Nombre del script
$1    # Primer parámetro
$2    # Segundo parámetro
$#    # Número de parámetros
$@    # Todos los parámetros
$?    # Código de salida del último comando
```

## Comprobar archivos

```bash
[ -f "$archivo" ]     # Es un archivo
[ -d "$directorio" ]  # Es un directorio
[ ! -f "$archivo" ]   # No es un archivo existente
[ -e "$ruta" ]        # Existe la ruta
```

## Contador

```bash
contador=0
contador=$((contador + 1))
echo "$contador"
```

---

**Consejo final para el examen:** aprende primero los comandos de la chuleta y después intenta escribir los ejercicios 5, 6, 7 y 8 sin mirar las soluciones. Son los que mejor te permiten practicar parámetros, condicionales, bucles y contadores.
