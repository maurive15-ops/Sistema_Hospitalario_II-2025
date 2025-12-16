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
    public class ConsultorioD : conexion
    {
        public DataSet listar_cons()
        {
            return SqlHelper.ExecuteDataset(con, "listar_cons");
        }
        public void InsertarC(ConsultorioE ctorio)
        {
            SqlHelper.ExecuteNonQuery(con, "insert_cons", ctorio.num_consultorio, ctorio.especialidad_asignada, ctorio.piso, ctorio.estado);
        }
        public void ActualizarC(ConsultorioE ctorio)
        {
            SqlHelper.ExecuteNonQuery(con, "editar_cons", ctorio.id_consultorio, ctorio.num_consultorio, ctorio.especialidad_asignada, ctorio.piso, ctorio.estado);
        }
        public void EliminarC(ConsultorioE ctorio)
        {
            SqlHelper.ExecuteNonQuery(con, "eliminar_cons", ctorio.id_consultorio);
        }

    }
}
