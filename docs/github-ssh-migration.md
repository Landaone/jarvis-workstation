# Migración HTTPS → SSH en GitHub

Este proceso convierte un repositorio Git que usa HTTPS en uno que usa SSH para eliminar autenticación manual.

---

Ejecuta:

git remote -v

Esto muestra cómo está configurado el repositorio. Si ves https://github.com/... significa que aún usa HTTPS y necesita migración.

---

Genera una clave SSH para esta máquina:

ssh-keygen -t ed25519 -C "tu_email@example.com"

Esto crea una clave única que identifica este equipo ante GitHub. Usa ENTER en todas las opciones.

---

Activa el agente SSH y carga la clave:

eval "$(ssh-agent -s)"
ssh-add ~/.ssh/id_ed25519

Esto permite que el sistema use la clave sin pedirla constantemente.

---

Muestra la clave pública:

cat ~/.ssh/id_ed25519.pub

Copia completamente el resultado porque es lo que se registra en GitHub.

---

Añade la clave a GitHub:

gh ssh-key add ~/.ssh/id_ed25519.pub

Esto autoriza esta máquina en tu cuenta de GitHub.

---

Cambia el repositorio de HTTPS a SSH:

git remote set-url origin git@github.com:USUARIO/REPO.git

Esto elimina el uso de HTTPS y activa SSH como método de conexión.

---

Verifica la conexión:

ssh -T git@github.com

Si funciona correctamente verás un mensaje de autenticación exitosa.

---

Prueba el flujo completo:

git push

Si no pide credenciales, la migración está completada.