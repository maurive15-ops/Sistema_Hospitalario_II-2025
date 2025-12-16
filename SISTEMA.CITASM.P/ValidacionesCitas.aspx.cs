using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using SISTEMA.CITASM.N;
using SISTEMA.CITASM.E;

namespace SISTEMA.CITASM.P
{
    public partial class ValidacionesCitas : System.Web.UI.Page
    {
        ValidarCitaN valN = new ValidarCitaN();
        ValidarCitaE valE = new ValidarCitaE();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                CargarDropDowns();
            }

        }
        private void CargarDropDowns()
        {
            // Médicos
            ddlMedico.DataSource = valN.ListarMedicos(); 
            ddlMedico.DataTextField = "Nombres"; 
            ddlMedico.DataValueField = "IdMedico"; 
            ddlMedico.DataBind();
            ddlMedico.Items.Insert(0, new ListItem("--Seleccione--", "0"));

            // Pacientes
            ddlPaciente.DataSource = valN.ListarPacientes();
            ddlPaciente.DataTextField = "nombres";
            ddlPaciente.DataValueField = "id_paciente";
            ddlPaciente.DataBind();
            ddlPaciente.Items.Insert(0, new ListItem("--Seleccione--", "0"));

            // Consultorios
            ddlConsultorio.DataSource = valN.ListarConsultorios();
            ddlConsultorio.DataTextField = "num_consultorio";
            ddlConsultorio.DataValueField = "id_consultorio";
            ddlConsultorio.DataBind();
            ddlConsultorio.Items.Insert(0, new ListItem("--Seleccione--", "0"));
        }

        protected void btnValidar_Click(object sender, EventArgs e)
        {
            int idMedico = int.Parse(ddlMedico.SelectedValue);
            int idPaciente = int.Parse(ddlPaciente.SelectedValue);
            int idConsultorio = int.Parse(ddlConsultorio.SelectedValue);
            DateTime fecha = DateTime.Parse(txtFecha.Text);
            TimeSpan hora = TimeSpan.Parse(txtHora.Text);

            valN = new ValidarCitaN();
            string resultado = valN.ValidarCita(idMedico, idPaciente, idConsultorio, fecha, hora);

            ResultadoPanel.Visible = true;
            lblResultado.Text = resultado;
        }

    }
}