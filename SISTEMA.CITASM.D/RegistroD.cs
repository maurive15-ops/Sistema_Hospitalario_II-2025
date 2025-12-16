using Microsoft.ApplicationBlocks.Data;
using SISTEMA.CITASM.E;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace SISTEMA.CITASM.D
{
    public class RegistroD:conexion
    {
        RegistroE rgtE = new RegistroE();


        public DataSet ListarRegistros()
        {
            return SqlHelper.ExecuteDataset(con, "usp_Listar_Registro");
        }
        public void InsertarRegistros(RegistroE E)
        {
            SqlHelper.ExecuteNonQuery(con, "usp_Insertar_Registro", E.id_medico, E.id_paciente, E.id_consultorio, E.fecha, E.hora);
        }
        public void ActualizaRegistros(RegistroE E)
        {
            SqlHelper.ExecuteNonQuery(con, "usp_Actualizar_Registro", E.id, E.fecha, E.hora);
        }
        public void EliminarRegistros(RegistroE E)
        {
            SqlHelper.ExecuteNonQuery(con, "usp_Eliminar_Registro", E.id);
        }
    }
}
