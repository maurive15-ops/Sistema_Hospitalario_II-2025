using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Data;
using Microsoft.ApplicationBlocks.Data;
using SISTEMA.CITASM.E;

namespace SISTEMA.CITASM.D
{
    public class PacienteD : conexion
    {
        public DataSet listarP()
        {
            return SqlHelper.ExecuteDataset(con, "ListarPacientes");
        }
        public void InsertarP(PacienteE pac)
        {
            SqlHelper.ExecuteNonQuery(con, "InsertarPacientes", pac.dni, pac.nombres, pac.telefono, pac.direccion, pac.correo);
        }
        public void ActualizarP(PacienteE pac)
        {
            SqlHelper.ExecuteNonQuery(con, "actualizarPacientes", pac.id_paciente, pac.dni, pac.nombres, pac.telefono, pac.direccion, pac.correo);
        }
        public void EliminarP(PacienteE pac)
        {
            SqlHelper.ExecuteNonQuery(con, "eliminarPacientes", pac.id_paciente);


        }
    }
}
