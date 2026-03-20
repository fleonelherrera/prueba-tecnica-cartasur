using ejercicio_prueba_tecnica.Services;

FechaMasVentasService service = new FechaMasVentasService();

DateTime fecha = service.ObtenerFechaConMasVentas();

Console.WriteLine("La fecha con más ventas es: " + fecha);