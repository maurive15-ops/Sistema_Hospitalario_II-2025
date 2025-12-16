using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using Microsoft.ApplicationBlocks.Data;
using System.Data;
using SISTEMA.CITASM.E;

namespace SISTEMA.CITASM.D
{
    public class medicosD : conexion
    {
        public DataSet LisM()
        {
            return SqlHelper.ExecuteDataset(con, "SP_ListarMedicos");
        }
        public void AgrM(medicosE med)
        {
            SqlHelper.ExecuteNonQuery(con, "SP_InsertarMedico", med.DNI,med.Nombres,med.Especialidad,med.Telefono,med.Email);
        }
        public void ModM(medicosE med)
        {
            SqlHelper.ExecuteNonQuery(con, "SP_ActualizarMedico", med.IdMedico,med.DNI, med.Nombres, med.Especialidad, med.Telefono, med.Email);
        }
        public void EliM(medicosE med)
        {
            SqlHelper.ExecuteNonQuery(con, "SP_EliminarMedico", med.IdMedico);
        }
    }
}
