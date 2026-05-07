<%-- 
    Document   : productos
    Created on : 7 may 2026, 5:37:09 p.m.
    Author     : pauli
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Lista de Productos</title>
    </head>
    <body>
        <h1>Productos Disponibles</h1>
        <p><a href="CarritoServlet?accion=ver">Ver carrito</a></p>
        <!-- Tabla de productos -->
    <table border="1" cellpadding="5" cellspacing="0">
        <!-- Encabezado -->
        <thead>
        <tr>
            <th>ID</th>
            <th>Producto</th>
            <th>Precio</th>
            <th>Acción</th>
        </tr>
        </thead>
        <tbody>
        <!-- Recorre la lista de productos -->
        <c:forEach var="p" items="${productos}">
        <tr>
            <td>${p.id}</td>
            <td>${p.nombre}</td>
            <td>${p.precio}</td>
            <td>
                <form action="CarritoServlet" method="post" style="display:inline;">
                    <input type="hidden" name="accion" value="agregar">
                    <input type="hidden" name="idProducto" value="${p.id}">
                    <button type="submit">Agregar al carrito</button>
                </form>
            </td>
        </tr>
    </c:forEach>
        </tbody>
    </table>

    <!-- Link para volver -->
    <p><a href="index.jsp">Volver al inicio</a></p>
    </body>
</html>
