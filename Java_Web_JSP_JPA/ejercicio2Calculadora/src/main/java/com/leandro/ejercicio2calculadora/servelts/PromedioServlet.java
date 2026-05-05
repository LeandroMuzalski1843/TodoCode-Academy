
package com.leandro.ejercicio2calculadora.servelts;

import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "PromedioServlet", urlPatterns = {"/PromedioServlet"})
public class PromedioServlet extends HttpServlet {


    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
    }


    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
            
        //Recibe los datos
        String nombre = request.getParameter("nombre");
        //es nota1Str ya que recibe como string, luego hay que hacer la convercion 
        String nota1Str = request.getParameter("nota1");
        String nota2Str = request.getParameter("nota2");
        String nota3Str = request.getParameter("nota3");
        
        //convierte las notas de string a numero (dentro de un try por si una nota no es numerica o esta vacia)
        try{
            double nota1 = Double.parseDouble(nota1Str);
            double nota2 = Double.parseDouble(nota2Str);
            double nota3 = Double.parseDouble(nota3Str);
            
            double promedio = (nota1+nota2+nota3)/3.0;
            
            String mensaje;
            if(promedio >= 6){
                mensaje = "Aprobado";
            } else {
                mensaje = "Desaprobado";
            }
            
            //Se seta los atributos para usar en resultados.jsp
            request.setAttribute("nombre", nombre);
            request.setAttribute("nota1", nota1);
            request.setAttribute("nota2", nota2);
            request.setAttribute("nota3", nota3);
            request.setAttribute("promedio", promedio);
            request.setAttribute("mensaje", mensaje);
            
            
        } catch (NumberFormatException e) {
            // Si alguna nota no es numérica o está vacía
            request.setAttribute("error", "Debes ingresar números válidos para todas las notas.");
        }
        
         // Forward a la JSP de resultado
         //el servidor, mandá esta request a resultado.jsp para que continúe el procesamiento
         //forward es una transferencia interna en el servidor
        request.getRequestDispatcher("resultado.jsp").forward(request, response);
        
    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }

}
