using System;
using ejercicio_prueba_tecnica.Data;

namespace ejercicio_prueba_tecnica.Services
{
    public class FechaMasVentasService
    {
        private readonly AccesoDatos _accesoDatos;

        public FechaMasVentasService(AccesoDatos accesoDatos)
        {
            _accesoDatos = accesoDatos;
        }

        public DateTime ObtenerFechaConMasVentas()
        {
            return _accesoDatos.ObtenerFechaConMasVentas();
        }
    }
}
