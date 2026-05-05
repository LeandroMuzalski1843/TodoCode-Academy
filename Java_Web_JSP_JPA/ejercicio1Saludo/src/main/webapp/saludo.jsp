<%-- 
    Document   : saludo
    Created on : 5 may 2026, 6:22:10 p.m.
    Author     : pauli
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Saludo</title>
    </head>
    <body>
        <% 
            // Obtiene el valor enviado desde el formulario (index.jsp)
            // "nombre" debe coincidir con el atributo name del input
            String nombre = request.getParameter("nombre");
            
            //Campo nulo o campo vacio
            if (nombre == null || nombre.trim().isEmpty()) {
                   nombre = "invitado";
               }
        %>
        
         <h1>Hola, <%= nombre %>, ¡bienvenido a mi primera app con JSP!</h1>
         
         <p><a href="index.jsp">Volver</a></p>
    </body>
</html>
