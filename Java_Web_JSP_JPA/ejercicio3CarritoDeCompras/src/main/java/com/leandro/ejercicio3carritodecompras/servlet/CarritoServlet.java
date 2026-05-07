
package com.leandro.ejercicio3carritodecompras.servlet;

import com.leandro.ejercicio3carritodecompras.model.ItemCarrito;
import com.leandro.ejercicio3carritodecompras.model.Producto;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;


@WebServlet(name = "CarritoServlet", urlPatterns = {"/CarritoServlet"})
public class CarritoServlet extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
    }
    
    // "Catálogo" de productos hardcodeado en memoria (lptm usa mapa el ejemplo)
    private static final Map<Integer, Producto> CATALOGO = new LinkedHashMap<>();

    @Override  // Sobrescribe el método init() de HttpServlet
    public void init() throws ServletException{
        // Ejecuta la inicialización original del servlet
        super.init();
        
        // Agregamos productos de ejemplo al catálogo
         CATALOGO.put(1, new Producto(1, "Mouse", 10000.0));
        CATALOGO.put(2, new Producto(2, "Teclado", 15000.0));
        CATALOGO.put(3, new Producto(3, "Monitor", 80000.0));
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        procesar(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        procesar(request, response);
    }
    
     private void procesar(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
           // Obtiene el parámetro "accion" enviado desde la URL o formulario
           String accion = request.getParameter("accion");
           //Si no se recibio ninguna accion
            if (accion == null) {
               //Se asigna una accion por defecto
               accion = "listarProductos";
           }
            
             // Obtiene la sesión actual del usuario
            HttpSession sesion = request.getSession();
            // Evita warnings por conversión de tipos
            @SuppressWarnings("unchecked")
            // Recupera el carrito guardado en la sesión
            List<ItemCarrito> carrito = (List<ItemCarrito>) sesion.getAttribute("carrito");
            // Si el usuario todavía no tiene carrito
            if (carrito == null) {
                // Se crea una lista vacía
                carrito = new ArrayList<>();
                // Se guarda el carrito en la sesión
                sesion.setAttribute("carrito", carrito);
            }
           
           switch (accion) {
            case "agregar":
                agregarProducto(request, carrito);
                // Luego de agregar, mostramos el carrito
                mostrarCarrito(request, response, carrito);
                break;

            case "eliminar":
                eliminarProducto(request, carrito);
                mostrarCarrito(request, response, carrito);
                break;

            case "vaciar":
                carrito.clear();
                mostrarCarrito(request, response, carrito);
                break;

            case "ver":
                mostrarCarrito(request, response, carrito);
                break;

            case "listarProductos":
            default:
                listarProductos(request, response);
                break;
        }
     }
     
     private void listarProductos(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Pasamos la lista de productos al JSP
        request.setAttribute("productos", new ArrayList<>(CATALOGO.values()));
        request.getRequestDispatcher("productos.jsp").forward(request, response);
    }
     
    private void mostrarCarrito(HttpServletRequest request, HttpServletResponse response,
                                List<ItemCarrito> carrito)
            throws ServletException, IOException {

        double total = 0.0;
        for (ItemCarrito item : carrito) {
            total += item.getSubtotal();
        }

        request.setAttribute("carrito", carrito);
        request.setAttribute("total", total);

        request.getRequestDispatcher("carrito.jsp").forward(request, response);
    request.getRequestDispatcher("carrito.jsp").forward(request, response);
    }
    
    private void agregarProducto(HttpServletRequest request, List<ItemCarrito> carrito) {
        String idStr = request.getParameter("idProducto");
        if (idStr == null) return;

        int id = Integer.parseInt(idStr);
        Producto producto = CATALOGO.get(id);
        if (producto == null) return;

        // Buscamos si ya existe en el carrito
        for (ItemCarrito item : carrito) {
            if (item.getProducto().getId() == id) {
                item.incrementarCantidad();
                return;
            }
      }
        // Si no estaba, lo agregamos como nuevo
        carrito.add(new ItemCarrito(producto));
    }
    
    private void eliminarProducto(HttpServletRequest request, List<ItemCarrito> carrito) {
        String idStr = request.getParameter("idProducto");
        if (idStr == null) return;

        int id = Integer.parseInt(idStr);

        Iterator<ItemCarrito> it = carrito.iterator();
        while (it.hasNext()) {
            ItemCarrito item = it.next();
            if (item.getProducto().getId() == id) {
                it.remove();
                break;
            }
        }
    }
     
    
}
