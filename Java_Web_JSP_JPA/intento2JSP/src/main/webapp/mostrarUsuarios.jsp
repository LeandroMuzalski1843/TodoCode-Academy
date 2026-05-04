<%-- 
    Document   : mostrarUsuarios
    Created on : 28 abr 2026, 7:06:12 p.m.
    Author     : pauli
--%>


<%@page import="logica.Usuarios"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Mostrar Usuarios</title>
    </head>
    <body>
        <h1>Lista de Usuarios registrados</h1>
        <%
            List<Usuarios> listaUsuarios = (List<Usuarios>) request.getSession().getAttribute("listaUsuarios");
            int cont = 1;
            for (Usuarios usu : listaUsuarios) {
        %>
                <p><b>Usuario N° <%=cont%></b></p>
                <p>Id: <%=usu.getId()%> </p>
                <p>Dni: <%=usu.getDni()%> </p>
                <p>Nombre:  <%=usu.getNombre()%></p>
                <p>Apellido:  <%=usu.getApellido()%></p>
                <p>Telefono:  <%=usu.getTelefono()%></p>
                <p>------------------------------------------------------------</p>
                <% cont = cont +1;%>
         <%}%>
    </body>
</html>
