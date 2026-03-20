using System;
using Microsoft.Data.SqlClient;

namespace ejercicio_prueba_tecnica.Data
{
    public class AccesoDatos
    {
        public DateTime ObtenerFechaConMasVentas()
        {
            // La cadena de conexion debe ir en appsettings.json, sin embargo, por una cuestion de tiempos la deje aca
            using (SqlConnection conn = new SqlConnection("Server=localhost;Database=examen_tecnico_cartasur;TrustServerCertificate=true;Trusted_Connection=true;MultipleActiveResultSets=true"))
            {
                conn.Open();

                string consulta = "SELECT TOP 1 CAST(Fecha_venta AS DATE) " +
                    "FROM VENTAS " +
                    "GROUP BY CAST(Fecha_venta AS DATE) " +
                    "ORDER BY COUNT(*) DESC";

                using (SqlCommand cmd = new SqlCommand(consulta, conn))
                {   
                    object resultado = cmd.ExecuteScalar();
                    return resultado != null ? (DateTime)resultado : DateTime.MinValue;
                }
            }
        }
    }
}
