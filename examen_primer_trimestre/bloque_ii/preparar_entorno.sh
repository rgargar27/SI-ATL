 mkdir mantenimiento
 cd mantenimiento
 mkdir pendientes
 mkdir resueltas
 mkdir copias
 mkdir temporal
 cd pendientes
 touch equipo01.txt
 touch equipo02.txt
 touch equipo03.txt
 nano equipo01.txt
 ls
 nano equipo02.txt
 nano equipo03.txt
 cp equipo01.txt ../copias
ls
cd ..
 ls
cd copias
 ls
 cd ..
 cd pendientes
 mv equipo02.txt ../resueltas
 nano equipo03.txt
 nano equipo03.txt
 ls
 cd..
 cd ..
 cd temporal
 touch resgistro.txt
 rm resgistro.txt
 cd ..
 rmdir temporal
 cd pendientes
 ls
 cd ..
 cd resueltas
 cat equipo02.txt
 cd ..
 apt install tree
 tree
