============================================================
   BLOG APP - MANUAL DE INSTALACIÓN Y USO
============================================================

DESCRIPCIÓN:
Sistema de blog moderno con autenticación, roles de usuario,
comentarios, subida de imágenes y modo oscuro.

------------------------------------------------------------
1. REQUISITOS PREVIOS
------------------------------------------------------------
Antes de empezar, asegúrate de tener instalado en tu computadora:
- Ruby (versión 3.x o superior)
- PostgreSQL (Base de datos)
- Git

------------------------------------------------------------
2. INSTALACIÓN RÁPIDA (COMANDOS)
------------------------------------------------------------
Abre tu terminal (consola) y ejecuta estos 4 comandos en orden:

Paso 1: Descargar el proyecto
   git clone <AQUI_PEGAS_LA_URL_DE_TU_REPO_GITHUB>

Paso 2: Entrar a la carpeta
   cd blog_app

Paso 3: Instalación Automática (Instala gemas y crea la base de datos)
   ruby bin/setup

   *Nota: Si este paso falla en la base de datos, abre el archivo 
   config/database.yml y pon tu contraseña real de PostgreSQL.

Paso 4: Iniciar el Servidor

    Probar primero con rails s o rails server

   foreman start -f Procfile.dev

   *Si el comando anterior no funciona en tu Windows, usa:
   ruby bin/dev

------------------------------------------------------------
3. CÓMO ENTRAR (USUARIOS DE PRUEBA)
------------------------------------------------------------
Una vez encendido el servidor, abre tu navegador en:
http://localhost:3000

Puedes iniciar sesión con cualquiera de estos usuarios pre-creados:

--- ADMINISTRADOR (Acceso total) ---
Correo:     admin@blog.com
Contraseña: password123

--- MODERADOR (Puede editar/borrar posts, pero no usuarios) ---
Correo:     moderator@blog.com
Contraseña: password123

--- USUARIO NORMAL (Solo puede comentar y crear sus propios posts) ---
Correo:     user@blog.com
Contraseña: password123

------------------------------------------------------------
4. API REST (PARA DESARROLLADORES)
------------------------------------------------------------
Si deseas consumir los datos en formato JSON:
GET: http://localhost:3000/api/v1/articles