 groupadd redactores
 groupadd revisores 
 useradd -m -g redactores -s  /bin/bash lucia
 useradd -m -g redactores -s  /bin/bash marcos
 useradd -m -g revisores -s /bin/bash nora  
 useradd -m -g revisores -s /bin/sh pablo
 usermod -aG redactores nora
 usermod -s /bin/bash pablo
 ls -ld
 ls -ld /home/lucia /home/marcos /home/nora /home/pablo
 mkdir srv
 cd srv
 mkdir editorial
 cd editorial
 mkdir borradores
 cd borradores
 touch ideas.txt
 cd ..
 mkdir entregas
 touch normas.txt
 cd entregas
 touch articulo.txt
 cd ..
 nano normas.txt
cd borradores
 nano ideas.txt
 cd ..
 cd entregas
 nano articulo.txt
 cd ..
 cd ..
 cd ..
 chown root:root srv/editorial
 chown lucia:redactores srv/editorial/borradores
 chown lucia:redactores srv/editorial/borradores/ideas.txt
 chown marcos:revisores srv/editorial/entregas
 chown marcos:revisores srv/editorial/entregas/articulo.txt
 chown root:root srv/editorial/normas.txt
 chown root:root srv/editorial
 chown lucia:redactores srv/editorial/borradores
 chown lucia:redactores srv/editorial/borradores/ideas.txt
 chown marcos:revisores srv/editorial/entregas
 chown marcos:revisores srv/editorial/entregas/articulo.txt
 chown root:root srv/editorial/normas.txt
 chmod 744 srv/editorial



root@ubuntu:~$ chmod 770 srv/editorial/borradores
root@ubuntu:~$ chmod 660 srv/editorial/borradores/ideas.txt
root@ubuntu:~$ chmod 750 srv/editorial/entregas
root@ubuntu:~$ chmod 640 srv/editorial/entregas/articulo.txt
root@ubuntu:~$ chmod 544 srv/editorial/normas.txt
