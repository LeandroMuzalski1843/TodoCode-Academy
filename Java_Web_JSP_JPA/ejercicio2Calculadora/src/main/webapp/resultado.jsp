
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Resultado del promedio</title>
    </head>
    <body>
        <h1>Resultado del promedio</h1>
        
        <%
            //el "error" sale de PromedioServlet, y aca hace la conversion a string
            String error = (String) request.getAttribute("error");
            if (error != null) {
        %>
                <p style="color:red;"><%= error %></p>
                <p><a href="index.jsp">Volver al formulario</a></p>
        <%
            }else{
                //La conversion de todos los datos
                String nombre = (String) request.getAttribute("nombre");
                Double nota1 = (Double) request.getAttribute("nota1");
                Double nota2 = (Double) request.getAttribute("nota2");
                Double nota3 = (Double) request.getAttribute("nota3");
                Double promedio = (Double) request.getAttribute("promedio");
                String mensaje = (String) request.getAttribute("mensaje");
        %>
     
                <%--Muestra los datos al usuario--%>
                <p><strong>Alumno:</strong> <%= nombre %></p>
                <p><strong>Notas:</strong> <%= nota1 %>, <%= nota2 %>, <%= nota3 %></p>
                <p><strong>Promedio:</strong> <%= promedio %></p>
                <p><strong>Estado:</strong> <%= mensaje %></p>
                
                 <p><a href="index.jsp">Calcular otro promedio</a></p>
        <%
            }
        %>         
        
    </body>
</html>
