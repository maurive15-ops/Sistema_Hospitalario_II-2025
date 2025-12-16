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
    public partial class ConsultoriosCRUD : System.Web.UI.Page
    {
        ConsultorioN cosoN = new ConsultorioN();
        ConsultorioE cosoE = new ConsultorioE();

        void VerConsult()
        {
            gvConsultorios.DataSource = cosoN.listar_cons();
            gvConsultorios.DataBind();
        }
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Page.IsPostBack) { return; }
            VerConsult();

            if (!Request.IsAuthenticated)
            {
                // Redirigir al Login si no está autenticado
                Response.Redirect("INICIOSESION.aspx");
            }

        }

        protected void gvConsultorios_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "GrabarC")
            {
                TextBox txtNC = (TextBox)gvConsultorios.FooterRow.FindControl("txtNConsultG");
                TextBox txtEA = (TextBox)gvConsultorios.FooterRow.FindControl("txtEspecialidadG");
                TextBox txtP = (TextBox)gvConsultorios.FooterRow.FindControl("txtPisoG");
                TextBox txtES = (TextBox)gvConsultorios.FooterRow.FindControl("txtEstadoG");
                cosoE.num_consultorio = int.Parse(txtNC.Text);
                cosoE.especialidad_asignada = txtEA.Text;
                cosoE.piso = int.Parse(txtP.Text);
                cosoE.estado = txtES.Text;
                cosoN.InsertarC(cosoE);
                gvConsultorios.EditIndex = -1;
                VerConsult();
            }
        }

        protected void gvConsultorios_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int n = e.RowIndex;
            TextBox txtIDCON = (TextBox)gvConsultorios.Rows[n].FindControl("txtIDA");
            TextBox txtNC2 = (TextBox)gvConsultorios.Rows[n].FindControl("txtNConsultA");
            TextBox txtEA2 = (TextBox)gvConsultorios.Rows[n].FindControl("txtEspecialidadA");
            TextBox txtPI = (TextBox)gvConsultorios.Rows[n].FindControl("txtPisoA");
            TextBox txtEST = (TextBox)gvConsultorios.Rows[n].FindControl("txtEstadoA");

            cosoE.id_consultorio = int.Parse(txtIDCON.Text);
            cosoE.num_consultorio = int.Parse(txtNC2.Text);
            cosoE.especialidad_asignada = txtEA2.Text;
            cosoE.piso = int.Parse(txtPI.Text);
            cosoE.estado = txtEST.Text;
            cosoN.ActualizarC(cosoE);
            gvConsultorios.EditIndex = -1;
            VerConsult();
        }

        protected void gvConsultorios_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int n = e.RowIndex;
            int xcod = int.Parse(gvConsultorios.DataKeys[n].Value.ToString());
            cosoE.id_consultorio = xcod;
            cosoN.EliminarC(cosoE);
            gvConsultorios.EditIndex = -1;
            VerConsult();
        }

        protected void gvConsultorios_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvConsultorios.EditIndex = -1;
            VerConsult();
        }

        protected void gvConsultorios_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvConsultorios.EditIndex = e.NewEditIndex;
            VerConsult();
        }

        protected void gvConsultorios_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvConsultorios.PageIndex = e.NewPageIndex;
            VerConsult();
        }
    }
}