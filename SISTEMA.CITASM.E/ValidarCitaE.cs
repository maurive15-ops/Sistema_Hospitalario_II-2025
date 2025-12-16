using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace SISTEMA.CITASM.E
{
    public class ValidarCitaE
    {
        public int IdMedico { get; set; }
        public int id_Paciente { get; set; }
        public int id_Consultorio { get; set; }
        public DateTime Fecha { get; set; }
        public TimeSpan Hora { get; set; }
    }
}
