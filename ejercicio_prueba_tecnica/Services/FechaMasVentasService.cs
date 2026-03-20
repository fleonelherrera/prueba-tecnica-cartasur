using System;
using ejercicio_prueba_tecnica.Data;

namespace ejercicio_prueba_tecnica.Services
{
    public class FechaMasVentasService
    {
        private readonly AccesoDatos _accesoDatos;

        public FechaMasVentasService()
        {
            _accesoDatos = new AccesoDatos();
        }

        public DateTime ObtenerFechaConMasVentas()
        {
            return _accesoDatos.ObtenerFechaConMasVentas();
        }
    }
}
