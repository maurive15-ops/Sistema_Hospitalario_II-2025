using Microsoft.ApplicationBlocks.Data;
using SISTEMA.CITASM.D;
using SISTEMA.CITASM.E;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Text;
using System.Threading.Tasks;


namespace SISTEMA.CITASM.N
{
    public class ValidarCitaN
    {
        ValidarCitaD valD = new ValidarCitaD();
        ValidarCitaE valE = new ValidarCitaE();

        public string ValidarCita(int idMedico, int idPaciente, int idConsultorio, DateTime fecha, TimeSpan hora)
        {
            if (valD.ValidarMedicoDisponible(idMedico, fecha, hora).Rows.Count > 0)
                return "El médico ya tiene cita a esa hora.";

            if (valD.ValidarConsultorioDisponible(idConsultorio, fecha, hora).Rows.Count > 0)
                return "El consultorio ya está ocupado.";

            if (valD.ValidarPacienteDia(idPaciente, fecha).Rows.Count > 0)
                return "El paciente ya tiene otra cita en ese día.";

            if (valD.ValidarIntervalo(idMedico, fecha, hora, 30).Rows.Count > 0)
                return "Hay otra cita del médico dentro del intervalo de 30 minutos.";

            return "Cita disponible ✔";
        }

        public DataTable ListarMedicos()
        {
            return valD.ListarMedicos(); 
        }

        public DataTable ListarPacientes()
        {
            return valD.ListarPacientes(); 
        }

        public DataTable ListarConsultorios()
        {
            return valD.ListarConsultorios(); 
        }
    }

}

