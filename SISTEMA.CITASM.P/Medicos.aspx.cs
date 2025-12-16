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
    public partial class Medicos : System.Web.UI.Page
    {

        medicosN MedN = new medicosN();
        medicosE MedE = new medicosE();
        void mostrar()
        {
            GridView1.DataSource = MedN.LisM();
            GridView1.DataBind();
        }
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Page.IsPostBack) { return; }
            mostrar();

            if (!Request.IsAuthenticated)
            {
                // Redirigir al Login si no está autenticado
                Response.Redirect("INICIOSESION.aspx");
            }


        }

        protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            //GridView1.DataBind();
            if (e.CommandName == "Agregar")
            {
                //txtId,txtApe,txtNom,txtTitulo
                TextBox txtDNI = (TextBox)GridView1.FooterRow.FindControl("txtDNI");
                TextBox txtNm = (TextBox)GridView1.FooterRow.FindControl("txtNms");
                TextBox txtEs = (TextBox)GridView1.FooterRow.FindControl("txtEsp");
                TextBox txtTel = (TextBox)GridView1.FooterRow.FindControl("txtTel");
                TextBox txtEmail = (TextBox)GridView1.FooterRow.FindControl("txtEmail");
                MedE.DNI= txtDNI.Text;
                MedE.Nombres = txtNm.Text;
                MedE.Especialidad = txtEs.Text;
                MedE.Telefono = txtTel.Text;
                MedE.Email = txtEmail.Text;
                MedN.AgrM(MedE);
                GridView1.EditIndex = -1;
                mostrar();
            }
        }

        protected void GridView1_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            GridView1.PageIndex = e.NewPageIndex;
            mostrar();
        }

        protected void GridView1_RowEditing(object sender, GridViewEditEventArgs e)
        {
            GridView1.EditIndex = e.NewEditIndex;
            mostrar();
        }

        protected void GridView1_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int n = e.RowIndex;
            TextBox txtId = (TextBox)GridView1.Rows[n].FindControl("txtID");
            TextBox txtDNI = (TextBox)GridView1.Rows[n].FindControl("txtDNI");
            TextBox txtNm = (TextBox)GridView1.Rows[n].FindControl("txtNms");
            TextBox txtEs = (TextBox)GridView1.Rows[n].FindControl("txtEsp");
            TextBox txtTel = (TextBox)GridView1.Rows[n].FindControl("txtTel");
            TextBox txtEmail = (TextBox)GridView1.Rows[n].FindControl("txtEmail");

            MedE.IdMedico = int.Parse(txtId.Text);
            MedE.DNI = txtDNI.Text;
            MedE.Nombres = txtNm.Text;
            MedE.Especialidad = txtEs.Text;
            MedE.Telefono = txtTel.Text;
            MedE.Email = txtEmail.Text;
            MedN.ModM(MedE);
            GridView1.EditIndex = -1;
            mostrar();
        }

        protected void GridView1_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int n = e.RowIndex;
            int idM = int.Parse(GridView1.DataKeys[n].Value.ToString());
            MedE.IdMedico = idM;
            MedN.EliM(MedE);
            GridView1.EditIndex = -1;
            mostrar();
        }

        protected void GridView1_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            GridView1.EditIndex = -1;
            mostrar();
        }
    }
}