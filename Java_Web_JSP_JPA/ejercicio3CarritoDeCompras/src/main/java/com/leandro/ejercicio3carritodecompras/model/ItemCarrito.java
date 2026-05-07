
package com.leandro.ejercicio3carritodecompras.model;

public class ItemCarrito {
    
    private Producto producto;
    private int cantidad;

    public ItemCarrito(Producto producto) {
        this.producto = producto;
        this.cantidad = 1;
    }

    public Producto getProducto() {
        return producto;
    }

    public void setProducto(Producto producto) {
        this.producto = producto;
    }

    public int getCantidad() {
        return cantidad;
    }
    
    public void incrementarCantidad() {
        this.cantidad++;
    }
    
    public void setCantidad(int cantidad) {
        this.cantidad = cantidad;
    }
    
    public double getSubtotal() {
        if (producto == null) return 0.0;
        return producto.getPrecio() * cantidad;
    }
    
}
