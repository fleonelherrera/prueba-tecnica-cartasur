using System;
using Microsoft.Data.SqlClient;
using Microsoft.IdentityModel.Tokens;

namespace ejercicio_prueba_tecnica.Data
{
    public class AccesoDatos
    {
        private readonly string _conecctionString;

        public AccesoDatos(string conecctionString)
        {
            _conecctionString = conecctionString;
        }

        public DateTime ObtenerFechaConMasVentas()
        {
            using (SqlConnection conn = new SqlConnection(_conecctionString))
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
