# Solucionario: usuarios, grupos y permisos en Linux

---

## Ejercicio 1. Equipo de desarrollo

### 1. Crear grupos y usuarios

```bash
groupadd backend
groupadd frontend

useradd -m -g backend -s /bin/bash alberto
useradd -m -g backend -s /bin/bash laura
useradd -m -g frontend -s /bin/bash sergio
useradd -m -g frontend -s /bin/bash nuria
```

### 2. Modificar shell y grupos

```bash
usermod -s /bin/sh sergio
usermod -aG frontend laura
```

`usermod -aG` añade un grupo secundario sin sustituir los grupos secundarios previos. `usermod -s` cambia la shell de inicio de sesión configurada en `/etc/passwd`.

### 3. Comprobar la configuración

```bash
id alberto
id laura
id sergio
id nuria

ls -ld /home/alberto /home/laura /home/sergio /home/nuria
getent passwd alberto laura sergio nuria
```

`laura` debe pertenecer a `backend` como grupo principal y a `frontend` como secundario. La última columna de la entrada de `sergio` en `/etc/passwd` debe ser `/bin/sh`.

---

## Ejercicio 2. Proyecto Atlas

### 1. Preparar usuarios y estructura

```bash
groupadd proyecto_atlas

useradd -m -s /bin/bash david
useradd -m -s /bin/bash elena
useradd -m -s /bin/bash marcos

usermod -aG proyecto_atlas david
usermod -aG proyecto_atlas elena

mkdir -p /srv/atlas/codigo /srv/atlas/documentacion

echo "Código principal de Atlas" > /srv/atlas/codigo/main.txt
echo "Manual de Atlas" > /srv/atlas/documentacion/manual.txt
echo "Configuración privada" > /srv/atlas/configuracion.txt
```

Los grupos principales de `david`, `elena` y `marcos` son los que haya configurado `useradd` por defecto en el escenario. Lo importante es que `david` y `elena` estén en el grupo secundario `proyecto_atlas`, y que `marcos` no lo esté.

### 2. Asignar propietarios y permisos

```bash
chown root:root /srv/atlas
chmod 755 /srv/atlas

chown david:proyecto_atlas /srv/atlas/codigo
chown david:proyecto_atlas /srv/atlas/codigo/main.txt
chown elena:proyecto_atlas /srv/atlas/documentacion
chown elena:proyecto_atlas /srv/atlas/documentacion/manual.txt
chown root:root /srv/atlas/configuracion.txt

chmod 770 /srv/atlas/codigo
chmod 750 /srv/atlas/documentacion
chmod 660 /srv/atlas/codigo/main.txt
chmod 640 /srv/atlas/documentacion/manual.txt
chmod 600 /srv/atlas/configuracion.txt
```

### 3. Comprobar identidades y permisos

```bash
id david
id elena
id marcos

ls -ld /srv/atlas /srv/atlas/codigo /srv/atlas/documentacion
ls -l /srv/atlas/codigo /srv/atlas/documentacion
ls -l /srv/atlas/configuracion.txt
```

### 4. Probar operaciones reales

Ejecuta las siguientes comprobaciones desde la sesión de root. Utiliza su nombre_usuario para cambiar de usuario y exit para regresar a la sesión de root después de cada comprobación.

```bash
# Permitido: David modifica main.txt
su david
echo "Cambio de David" >> /srv/atlas/codigo/main.txt
exit

# Permitido: Elena modifica main.txt
su elena
echo "Cambio de Elena" >> /srv/atlas/codigo/main.txt
exit

# Denegado: Marcos intenta leer main.txt
su marcos 
cat /srv/atlas/codigo/main.txt
exit

# Permitido: David lee manual.txt
su david 
cat /srv/atlas/documentacion/manual.txt
exit

# Denegado: David intenta modificar manual.txt
su david
echo "Cambio" >> /srv/atlas/documentacion/manual.txt
exit

# Denegado: Elena intenta leer configuracion.txt
su elena
cat /srv/atlas/configuracion.txt
exit
```

### Permisos esperados

| Elemento | Modo | Razón |
|---|---|---|
| `atlas/` | `755` | Permite atravesar la carpeta común |
| `codigo/` | `770` | Propietario y grupo tienen acceso completo |
| `main.txt` | `660` | El propietario y el grupo pueden leer y escribir |
| `documentacion/` | `750` | El grupo puede listar y entrar, pero no escribir |
| `manual.txt` | `640` | El grupo solo puede leer |
| `configuracion.txt` | `600` | Acceso exclusivo de `root` |

**Explicación importante:** como `documentacion/` no concede escritura al grupo, David no puede borrar ni sustituir `manual.txt`, aunque sí pueda leerlo. A su vez, `manual.txt` no concede escritura al grupo.

---

## Ejercicio 3. Reorganización en NovaTech

### 1. Crear grupos, usuarios y estructura

```bash
groupadd sistemas
groupadd soporte

useradd -m -g sistemas -s /bin/bash adrian
useradd -m -g sistemas -s /bin/bash beatriz
useradd -m -g soporte -s /bin/bash cristina
useradd -m -g soporte -s /bin/sh diego

mkdir -p /srv/novatech/sistemas /srv/novatech/soporte /srv/novatech/publico

echo "Servidores activos" > /srv/novatech/sistemas/servidores.txt
echo "Incidencias abiertas" > /srv/novatech/soporte/incidencias.txt
echo "Avisos de la empresa" > /srv/novatech/publico/avisos.txt
```

### 2. Propietarios y permisos iniciales

```bash
chown root:root /srv/novatech
chmod 755 /srv/novatech

chown adrian:sistemas /srv/novatech/sistemas
chown adrian:sistemas /srv/novatech/sistemas/servidores.txt

chown cristina:soporte /srv/novatech/soporte
chown cristina:soporte /srv/novatech/soporte/incidencias.txt

chown root:root /srv/novatech/publico
chown root:root /srv/novatech/publico/avisos.txt

chmod 770 /srv/novatech/sistemas /srv/novatech/soporte
chmod 660 /srv/novatech/sistemas/servidores.txt
chmod 660 /srv/novatech/soporte/incidencias.txt
chmod 755 /srv/novatech/publico
chmod 644 /srv/novatech/publico/avisos.txt
```

### 3. Aplicar los cambios

```bash
usermod -aG soporte beatriz
usermod -s /bin/bash diego

chmod 640 /srv/novatech/soporte/incidencias.txt
chmod 750 /srv/novatech/soporte
chmod 644 /srv/novatech/publico/avisos.txt
```

**Corrección clave:** hay que combinar `chmod 640` sobre el archivo con `chmod 750` sobre su directorio. Si `soporte/` conservara `770`, Diego no podría escribir directamente en `incidencias.txt`, pero sí podría eliminarlo o reemplazarlo porque tendría escritura sobre el directorio. Con `750`, el grupo conserva lectura y acceso, pero no escritura en el directorio.

### 4. Verificación de identidad y permisos

```bash
id beatriz
id diego

getent passwd diego

ls -ld /srv/novatech/sistemas /srv/novatech/soporte /srv/novatech/publico
ls -l /srv/novatech/sistemas /srv/novatech/soporte /srv/novatech/publico
```

### 5. Verificación de accesos

Ejecutar **desde `root`**:

```bash
# Permitido: Adrián entra en sistemas
su adrian 
cd /srv/novatech/sistemas 
exit

# Denegado: Cristina intenta entrar en sistemas
su cristina 
cd /srv/novatech/sistemas 
exit

# Permitido: Beatriz entra en soporte
su beatriz 
cd /srv/novatech/soporte 
exit

# Diego utiliza Bash
su diego 
echo "$0"
exit

# Permitido: Diego lee incidencias
su diego
cat /srv/novatech/soporte/incidencias.txt
exit

# Denegado: Diego intenta modificar incidencias
su diego 
echo "Prueba" >> /srv/novatech/soporte/incidencias.txt
exit

# Denegado: Diego intenta borrar incidencias
su diego 
rm -f /srv/novatech/soporte/incidencias.txt
exit

# Permitido: Cristina modifica incidencias
su cristina 
echo "Resuelta" >> /srv/novatech/soporte/incidencias.txt
exit

# Permitido: Adrián lee avisos
su adrian 
cat /srv/novatech/publico/avisos.txt
exit

# Denegado: Adrián intenta modificar avisos
su adrian 
echo "Prueba" >> /srv/novatech/publico/avisos.txt
exit
```

### Configuración final esperada

| Elemento | Propietario:grupo | Permisos |
|---|---|---|
| `novatech/` | `root:root` | `755` |
| `sistemas/` | `adrian:sistemas` | `770` |
| `servidores.txt` | `adrian:sistemas` | `660` |
| `soporte/` | `cristina:soporte` | `750` |
| `incidencias.txt` | `cristina:soporte` | `640` |
| `publico/` | `root:root` | `755` |
| `avisos.txt` | `root:root` | `644` |

**Respuesta al apartado 11:** los permisos del archivo determinan quién puede leerlo o escribir en él. Sin embargo, borrar o cambiar el nombre de un archivo requiere permisos sobre el directorio que lo contiene. Por eso no basta con retirar la escritura a `incidencias.txt`: también hay que retirar la escritura al grupo en `soporte/`.
