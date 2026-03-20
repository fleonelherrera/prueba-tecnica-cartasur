using ejercicio_prueba_tecnica.Data;
using ejercicio_prueba_tecnica.Services;
using Microsoft.Extensions.Configuration;

// LEO CONFIG
var config = new ConfigurationBuilder()
    .AddJsonFile("appsettings.json")
    .Build();

string connectionString = config.GetConnectionString("DefaultConnection");

AccesoDatos data = new AccesoDatos(connectionString);

FechaMasVentasService service = new FechaMasVentasService(data);

DateTime fecha = service.ObtenerFechaConMasVentas();

Console.WriteLine("La fecha con más ventas es: " + fecha);