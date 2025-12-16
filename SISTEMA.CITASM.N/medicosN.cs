using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Data;
using SISTEMA.CITASM.D;
using SISTEMA.CITASM.E;


namespace SISTEMA.CITASM.N
{
    public class medicosN
    {
        medicosD MedD = new medicosD();
        medicosE obje = new medicosE();
        public DataSet LisM()
        {
            return MedD.LisM();
        }
        public void AgrM(medicosE med)
        {
            MedD.AgrM(med);
        }
        public void ModM(medicosE med)
        {
            MedD.ModM(med);
        }
        public void EliM(medicosE med)
        {
            MedD.EliM(med);
        }
    }
}
