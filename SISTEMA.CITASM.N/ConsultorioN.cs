using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Data;
using SISTEMA.CITASM.D;
using SISTEMA.CITASM.E;
using System.Threading.Tasks;

namespace SISTEMA.CITASM.N
{
    public class ConsultorioN
    {
        ConsultorioD cosoD = new ConsultorioD();
        ConsultorioE cosoE = new ConsultorioE();

        public DataSet listar_cons()
        {
            return cosoD.listar_cons();
        }
        public void InsertarC(ConsultorioE ctorio)
        {
            cosoD.InsertarC(ctorio);
        }
        public void ActualizarC(ConsultorioE ctorio)
        {
            cosoD.ActualizarC(ctorio);
        }
        public void EliminarC(ConsultorioE ctorio)
        {
            cosoD.EliminarC(ctorio);
        }
    }
}
