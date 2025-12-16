using Microsoft.ApplicationBlocks.Data;
using SISTEMA.CITASM.E;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace SISTEMA.CITASM.D
{
    public class ValidarCitaD : conexion
    {
        public DataTable ValidarMedicoDisponible(int idMedico, DateTime fecha, TimeSpan hora)
        {
            return SqlHelper.ExecuteDataset(con, "usp_Validar_Medico_Disponible",
                idMedico, fecha, hora).Tables[0];
        }

        public DataTable ValidarConsultorioDisponible(int idConsultorio, DateTime fecha, TimeSpan hora)
        {
            return SqlHelper.ExecuteDataset(con, "usp_Validar_Consultorio_Disponible",
                idConsultorio, fecha, hora).Tables[0];
        }

        public DataTable ValidarPacienteDia(int idPaciente, DateTime fecha)
        {
            return SqlHelper.ExecuteDataset(con, "usp_Validar_Paciente_Dia",
                idPaciente, fecha).Tables[0];
        }

        public DataTable ValidarIntervalo(int idMedico, DateTime fecha, TimeSpan hora, int intervalo)
        {
            return SqlHelper.ExecuteDataset(con, "usp_Validar_Intervalo",
                idMedico, fecha, hora, intervalo).Tables[0];
        }

        public DataTable ListarMedicos()
        {
            return SqlHelper.ExecuteDataset(con, "SP_ListarMedicos").Tables[0];
        }

        public DataTable ListarPacientes()
        {
            return SqlHelper.ExecuteDataset(con, "ListarPacientes").Tables[0];
        }

        public DataTable ListarConsultorios()
        {
            return SqlHelper.ExecuteDataset(con, "listar_cons").Tables[0];
        }
    }
}
