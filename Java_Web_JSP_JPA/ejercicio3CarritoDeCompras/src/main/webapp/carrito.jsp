<%-- 
    Document   : carrito
    Created on : 7 may 2026, 5:41:43 p.m.
    Author     : pauli
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
         <title>Carrito de compras</title>
</head>
<body>
<h1>Carrito de compras</h1>

<p><a href="CarritoServlet?accion=listarProductos">Seguir comprando</a></p>

<c:choose>
    <c:when test="${empty carrito}">
        <p>No hay productos en el carrito.</p>
    </c:when>
    <c:otherwise>
        <table border="1" cellpadding="5" cellspacing="0">
            <thead>
            <tr>
                <th>Producto</th>
                <th>Precio unitario</th>
                <th>Cantidad</th>
                <th>Subtotal</th>
                <th>Acción</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach var="item" items="${carrito}">
                <tr>
                    <td>${item.producto.nombre}</td>
                    <td>${item.producto.precio}</td>
                    <td>${item.cantidad}</td>
                    <td>${item.subtotal}</td>
                    <td>
                        <a href="CarritoServlet?accion=eliminar&idProducto=${item.producto.id}">Eliminar</a>
                    </td>
                </tr>
            </c:forEach>
            </tbody>
        </table>

        <p><strong>Total:</strong> ${total}</p>

        <p>
            <a href="CarritoServlet?accion=vaciar">Vaciar carrito</a>
        </p>
    </c:otherwise>
</c:choose>
</html>
