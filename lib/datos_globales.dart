class Product {
  final String codigo;
  final String nombre;
  final String categoria;
  final double precio;
  final int cantidad;

  Product({
    required this.codigo,
    required this.nombre,
    required this.categoria,
    required this.precio,
    required this.cantidad,
  });
}

class Supplier {
  final String codigo;
  final String nombreEmpresa;
  final String nombreContacto;
  final String telefono;
  final String correo;

  Supplier({
    required this.codigo,
    required this.nombreEmpresa,
    required this.nombreContacto,
    required this.telefono,
    required this.correo,
  });
}

class Purchase {
  final String numeroCompra;
  final String codigoProducto;
  final String codigoProveedor;
  final int cantidad;
  final DateTime fechaCompra;

  Purchase({
    required this.numeroCompra,
    required this.codigoProducto,
    required this.codigoProveedor,
    required this.cantidad,
    required this.fechaCompra,
  });
}

class Client {
  final String id;
  final String nombre;
  final String telefono;
  final String correo;

  Client({
    required this.id,
    required this.nombre,
    required this.telefono,
    required this.correo,
  });
}

class DatosGlobales {
  static final List<Product> productos = [];
  static final List<Supplier> proveedores = [];
  static final List<Purchase> compras = [];
  static final List<Client> clientes = [];
}
