@echo off
echo Copiando archivos a Tomcat...

xcopy "src\main\webapp\*" "C:\Users\pauli\OneDrive\Desktop\Todo Code Academy\Java_Web_JSP_JPA\Tomcat9\apache-tomcat-9.0.117\webapps\HolaMundo2\" /E /Y /I

echo Listo!