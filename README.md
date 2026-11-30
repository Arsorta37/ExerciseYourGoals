# ExerciseYourGoals
Web creada para las prácticas de la asignatura Sistemas de información por Andrés Lorente Pérez y Andrés Llorente Ojuel.

La base de datos está alojada en Clever Cloud, y la web está hosteada en https://exerciseyourgoals.onrender.com/

Como en ambos servicios tengo la versión gratuita, la web se apaga a los 15min sin uso, por lo que la primera conexión puede tardar unos segundos.
Por parte de la base de datos, solo se pueden tener 5 conexiones a la vez, lo que hace que no se pueda usar por muchos usuarios simultaneamente.



# Probarlo en local

### 1º Descargar todo el repositorio.


### 2º Tener Docker Desktop instalado e iniciado. 
(asegúrate de no estar usando el puerto 8080 con "docker compose down")


### 3º Abrir la carpeta del repositorio en la terminal y ejecutar lo siguiente:

docker compose up -d --build db    # 1. BD (ejecuta ddl.sql y roles.sql)

docker compose run --rm seed       # 2. puebla los datos

docker compose up -d --build web   # 3. levanta la web

### 4º Abrir http://localhost:8080 en el navegador.


### 5º Puedes iniciar sesión en la cuenta con correo "ADMIN" con la contraseña "eyg_admin"

Con esta cuenta puedes crear más rutinas globales, ejercicios, administradores y rutinas diarias.

(Recuerda cambiar la contraseña de ADMIN en cuanto inicies sesión)




# Probarlo conectándose a base de datos no local
(seguir antes los dos primeros pasos de Probarlo en local)

### 1º Crear un archivo ".env.cloud" en la misma carpeta.
En este archivo se definirán las variables de entorno. Para ello, modifica las siguientes variables sin dejar ningún espacio al rededor de los '=' y sin poner comillas a los valores:

EYG_DB_URL=jdbc:postgresql://TU_HOST:PUERTO/TU_BD?currentSchema=eyg

EYG_DB_USER=tu_usuario

EYG_DB_PASSWORD=tu_contraseña


### 2º Abrir la carpeta del repositorio en la terminal y ejecutar lo siguiente:

docker compose -f compose.cloud.yaml up -d --build

docker compose -f compose.cloud.yaml logs -f web

### CUIDADO: Poblar la base de datos no local borra todos los datos que estén originalmente
Por lo que hemos puesto un seguro con el que primero se tiene que confirmar que se está seguro al hacerlo en una BD no local. Para ello asignamos a la variable CONFIRMAR_SEED el valor "SI" en la terminal:

$env:CONFIRMAR_SEED = "SI"

docker compose -f compose.cloud.yaml run --rm seed
