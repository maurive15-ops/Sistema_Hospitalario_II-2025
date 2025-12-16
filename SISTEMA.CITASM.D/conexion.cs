using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Configuration;



namespace SISTEMA.CITASM.D
{
    public class conexion
    {
        public static string con = ConfigurationManager.ConnectionStrings["conexion"].ConnectionString;
    }
}
