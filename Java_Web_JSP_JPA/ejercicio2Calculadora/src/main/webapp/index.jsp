<%-- 
    Document   : index
    Created on : 5 may 2026, 7:30:15 p.m.
    Author     : pauli
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <h1>Ejercicio 2 - Calculadora de promedio de notas</h1>
            
            <%--La informacion va a PromedioServlet--%>
            <form action="PromedioServlet" method="post">
                <div>
                    <label for="nombre">Nombre del alumno:</label>
                    <input type="text" id="nombre" name="nombre" required>
                </div>
                <br>
                <div>
                    <label for="nota1">Nota 1:</label>
                    <input type="text" id="nota1" name="nota1" required>
                </div>
                <div>
                    <label for="nota2">Nota 2:</label>
                    <input type="text" id="nota2" name="nota2" required>
                </div>
                <div>
                    <label for="nota3">Nota 3:</label>
                    <input type="text" id="nota3" name="nota3" required>
                </div>
                <br>
                <button type="submit">Calcular promedio</button>
            </form>
    </body>
</html>
