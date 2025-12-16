using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace SISTEMA.CITASM.E
{
    public class RegistroE
    {
        public int id { get; set; }
        public int id_medico { get; set; }
        public int id_paciente { get; set; }
        public int id_consultorio { get; set; }
        public string dni { get; set; }
        public string nombres { get; set; }
        public DateTime fecha { get; set; }
        public TimeSpan hora { get; set; }
    }
}
