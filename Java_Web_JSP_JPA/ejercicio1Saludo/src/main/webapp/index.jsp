
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Ejercicio 1 Saludo</title>
    </head>
    <body>
       <h1>Datos del Usuario</h1>
       <%--en action es a donde manda la info --%>
        <form action="saludo.jsp" method="POST">
            <label>Nombre:</label>
            <input type="text" name="nombre" required>
            <br><br>
            <button type="submit">Enviar</button>
        </form>
        
    </body>
</html>
