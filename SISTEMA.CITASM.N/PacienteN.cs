using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using SISTEMA.CITASM.E;
using SISTEMA.CITASM.D;
using System.Data;

namespace SISTEMA.CITASM.N
{
    public class PacienteN
    {
        PacienteD pacD = new PacienteD();
        PacienteE pacE = new PacienteE();

        public DataSet listarP()
        {
            return pacD.listarP();
        }
        public void InsertarP(PacienteE pac)
        {
            pacD.InsertarP(pac);
        }
        public void ActualizarP(PacienteE pac)
        {
            pacD.ActualizarP(pac);
        }
        public void EliminarP(PacienteE pac)
        {
            pacD.EliminarP(pac);
        }
    }
}
