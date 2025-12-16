using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Data;
using SISTEMA.CITASM.E;
using SISTEMA.CITASM.D;

namespace SISTEMA.CITASM.N
{
    public class RegistroN
    {
        RegistroE rgtE = new RegistroE();
        RegistroD rgtD = new RegistroD();


        public DataSet ListarRegistros()
        {
            return rgtD.ListarRegistros();
        }
        public void InsertarRegistros(RegistroE E)
        {
            rgtD.InsertarRegistros(E);
        }
        public void ActualizaRegistros(RegistroE E)
        {
            rgtD.ActualizaRegistros(E);
        }
        public void EliminarRegistros(RegistroE E)
        {
            rgtD.EliminarRegistros(E);
        }
    }
}
