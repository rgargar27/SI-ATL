root@ubuntu:~$ ls
 1   Inicializacion  'Inicializacion 1'   datos_busqueda   filesystem   root
root@ubuntu:~$ chmod +x Inicializacion 1
root@ubuntu:~$ ls
 1   Inicializacion  'Inicializacion 1'   datos_busqueda   filesystem   root
root@ubuntu:~$ cd          
root@ubuntu:~$ ls 
 1   Inicializacion  'Inicializacion 1'   datos_busqueda   filesystem   root
root@ubuntu:~$ mkdir Directorio personal
root@ubuntu:~$ ls
 1   Directorio   Inicializacion  'Inicializacion 1'   datos_busqueda   filesystem   personal   root
root@ubuntu:~$ cd Directorio Personal
bash: cd: too many arguments
root@ubuntu:~$ cd Directorio/
root@ubuntu:~/Directorio$ mkdir empresa
root@ubuntu:~/Directorio$ cd empresa
root@ubuntu:~/Directorio/empresa$ mkdir documentos
root@ubuntu:~/Directorio/empresa$ mdir informes
Command 'mdir' not found, but can be installed with:
apt install mtools
root@ubuntu:~/Directorio/empresa$ mkdir informes
root@ubuntu:~/Directorio/empresa$ mkdir copias
root@ubuntu:~/Directorio/empresa$ mkdir temporal
root@ubuntu:~/Directorio/empresa$ cd documentos
root@ubuntu:~/Directorio/empresa/documentos$ touch clientes.txt
root@ubuntu:~/Directorio/empresa/documentos$ touch empleados.txt
root@ubuntu:~/Directorio/empresa/documentos$ touch proveedores.txt
root@ubuntu:~/Directorio/empresa/documentos$ cd clientes.txt
root@ubuntu:~/Directorio/empresa/documentos$ nano clientes.txt
root@ubuntu:~/Directorio/empresa/documentos$ cp clientes.txt
       
root@ubuntu:~/Directorio/empresa/documentos$ cp clientes.txt ../copias
root@ubuntu:~/Directorio/empresa/documentos$ cd ..
root@ubuntu:~/Directorio/empresa$ ls
copias  documentos  informes  temporal
root@ubuntu:~/Directorio/empresa$ cd copias
root@ubuntu:~/Directorio/empresa/copias$ ls
clientes.txt
root@ubuntu:~/Directorio/empresa/copias$ cd ..
root@ubuntu:~/Directorio/empresa$ cd documentos
root@ubuntu:~/Directorio/empresa/documentos$ mv empleados.txt ../informes
root@ubuntu:~/Directorio/empresa/documentos$ nano proveedores.txt
root@ubuntu:~/Directorio/empresa/documentos$ nano proveedores.txt
root@ubuntu:~/Directorio/empresa/documentos$ cd ..
root@ubuntu:~/Directorio/empresa$ cd ..
root@ubuntu:~/Directorio$ cd ..
root@ubuntu:~$ tree
Command 'tree' not found, but can be installed with:
apt install tree
root@ubuntu:~$ tree directorio
Command 'tree' not found, but can be installed with:
apt install tree
root@ubuntu:~$ cd directorio
bash: cd: directorio: No such file or directory
root@ubuntu:~$ cd Directorio/    
root@ubuntu:~/Directorio$ tree
Command 'tree' not found, but can be installed with:
apt install tree
root@ubuntu:~/Directorio$ cd empresa
root@ubuntu:~/Directorio/empresa$ tree empresa
Command 'tree' not found, but can be installed with:
apt install tree
root@ubuntu:~/Directorio/empresa$ apt install tree
root@ubuntu:~/Directorio/empresa$ tree
.
|-- copias
|   `-- clientes.txt
|-- documentos
|   |-- clientes.txt
|   |-- proveedores.txt
|   `-- proveedores_antiguos.txt
|-- informes
|   `-- empleados.txt
`-- temporal

6 directories, 4 files
root@ubuntu:~/Directorio/empresa$ 