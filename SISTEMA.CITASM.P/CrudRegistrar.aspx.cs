using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using SISTEMA.CITASM.E;
using SISTEMA.CITASM.N;

namespace SISTEMA.CITASM.P
{
    public partial class CrudRegistrar : System.Web.UI.Page
    {

        RegistroE rgtE = new RegistroE();
        RegistroN rgtN = new RegistroN();
        ConsultorioN consN = new ConsultorioN();
        medicosN MedN = new medicosN();
        PacienteN PacN = new PacienteN();

        void cargarDniPacientes(DropDownList ddl)
        {
            ddl.DataSource = PacN.listarP(); 
            ddl.DataValueField = "id_paciente";  
            ddl.DataTextField = "dni";           
            ddl.DataBind();
        }

        void cargarConsultorios(DropDownList ddl)
        {
            ddl.DataSource = consN.listar_cons(); 
            ddl.DataValueField = "id_consultorio";
            ddl.DataTextField = "num_consultorio";
            ddl.DataBind();
        }

        void cargarMedicos(DropDownList ddl)
        {
            ddl.DataSource = MedN.LisM();    
            ddl.DataValueField = "IdMedico";
            ddl.DataTextField = "Nombres";     
            ddl.DataBind();
        }


        public void mostrar()
        {
            GridView1.DataSource = rgtN.ListarRegistros();
            GridView1.DataBind();

            if (GridView1.FooterRow != null)
            {
                cargarMedicos((DropDownList)GridView1.FooterRow.FindControl("ddlMedico"));
              
                cargarConsultorios((DropDownList)GridView1.FooterRow.FindControl("ddlConsultorio"));
                cargarDniPacientes((DropDownList)GridView1.FooterRow.FindControl("ddlDniPaciente"));
            }
        }
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                mostrar();
                CargarFooterDropDowns();
                InicializarFooterFechayHora();
            }
             

            if (!Request.IsAuthenticated)
            {
                
                Response.Redirect("INICIOSESION.aspx");
            }

        }

        private void CargarFooterDropDowns()
        {
            DropDownList ddlMedico = (DropDownList)GridView1.FooterRow.FindControl("ddlMedico");
            DropDownList ddlConsultorio = (DropDownList)GridView1.FooterRow.FindControl("ddlConsultorio");
            DropDownList ddlDni = (DropDownList)GridView1.FooterRow.FindControl("ddlDniPaciente");
            
            if (ddlDni != null) cargarDniPacientes(ddlDni);
            if (ddlMedico != null) cargarMedicos(ddlMedico);
            if (ddlConsultorio != null) cargarConsultorios(ddlConsultorio);
        }

        // Inicializar fecha y hora por defecto en Footer
        private void InicializarFooterFechayHora()
        {
            TextBox txtFecha = (TextBox)GridView1.FooterRow.FindControl("txtFecha");
            TextBox txtHora = (TextBox)GridView1.FooterRow.FindControl("txtHora");

            if (txtFecha != null) txtFecha.Text = DateTime.Today.ToString("yyyy-MM-dd");
            if (txtHora != null) txtHora.Text = DateTime.Now.ToString("HH:mm");
        }




        protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "Insertar")
            {

                DropDownList ddlMedico = (DropDownList)GridView1.FooterRow.FindControl("ddlMedico");
                DropDownList ddlDniPaciente = (DropDownList)GridView1.FooterRow.FindControl("ddlDniPaciente");               
                DropDownList ddlConsultorio = (DropDownList)GridView1.FooterRow.FindControl("ddlConsultorio");
                TextBox txtFecha = (TextBox)GridView1.FooterRow.FindControl("txtFecha");
                TextBox txtHora = (TextBox)GridView1.FooterRow.FindControl("txtHora");


                rgtE.id_medico = int.Parse(ddlMedico.SelectedValue);
                rgtE.id_paciente = int.Parse(ddlDniPaciente.SelectedValue);               
                rgtE.id_consultorio = int.Parse(ddlConsultorio.SelectedValue);

                DateTime fecha;
                if (DateTime.TryParseExact(txtFecha.Text, "yyyy-MM-dd", System.Globalization.CultureInfo.InvariantCulture, System.Globalization.DateTimeStyles.None, out fecha))
                {
                    rgtE.fecha = fecha;
                }
                else
                {
                    // Mostrar mensaje o asignar fecha por defecto
                    rgtE.fecha = DateTime.Today;
                }

                TimeSpan hora;
                if (TimeSpan.TryParse(txtHora.Text, out hora))
                {
                    rgtE.hora = hora;
                }
                else
                {
                    rgtE.hora = new TimeSpan(0, 0, 0); 
                }

                rgtN.InsertarRegistros(rgtE);
                GridView1.EditIndex = -1;
                mostrar();
            }
        }


        protected void GridView1_RowEditing(object sender, GridViewEditEventArgs e)
        {
            GridView1.EditIndex = e.NewEditIndex;
            mostrar();

        }

        protected void GridView1_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int k = e.RowIndex;
            string id = GridView1.DataKeys[k].Value.ToString();
            rgtE.id = int.Parse(id);
            rgtN.EliminarRegistros(rgtE);
            mostrar();
        }

        protected void GridView1_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            GridView1.EditIndex = -1;
            mostrar();
        }

        protected void GridView1_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int k = e.RowIndex;
            int id = Convert.ToInt32(GridView1.DataKeys[k].Value);
            TextBox txtFecha = (TextBox)GridView1.Rows[k].FindControl("txtEditFecha");
            TextBox txtHora = (TextBox)GridView1.Rows[k].FindControl("txtEditHora");

            rgtE.id = id;
            rgtE.fecha = DateTime.Parse(txtFecha.Text).Date;
            rgtE.hora = TimeSpan.Parse(txtHora.Text);


            rgtN.ActualizaRegistros(rgtE);
            GridView1.EditIndex = -1;
            mostrar();
        }

        protected void GridView1_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            GridView1.PageIndex = e.NewPageIndex;
            mostrar();
        }

        protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
        {

        }
    }
}