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
    public partial class TablaPacientes : System.Web.UI.Page
    {
        PacienteN pacN = new PacienteN(); 
        PacienteE pacE = new PacienteE();

        void mostrar()
        {
            GridViewPacientes.DataSource = pacN.listarP(); //datasource llama al registro de datos de la tabla
            GridViewPacientes.DataBind(); //metodo que permite mostrar la tabla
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


        protected void GridViewPacientes_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "Ingresar")
            {
                //txtId,txtApe,txtNom,txtTitulo
                TextBox txtD = (TextBox)GridViewPacientes.FooterRow.FindControl("txtDni");
                TextBox txtN = (TextBox)GridViewPacientes.FooterRow.FindControl("txtNom");
                TextBox txtT = (TextBox)GridViewPacientes.FooterRow.FindControl("txtTel");
                TextBox txtL = (TextBox)GridViewPacientes.FooterRow.FindControl("txtDir");
                TextBox txtC = (TextBox)GridViewPacientes.FooterRow.FindControl("txtCor");
                pacE.dni = txtD.Text;
                pacE.nombres = txtN.Text;
                pacE.telefono = txtT.Text;
                pacE.direccion = txtL.Text;
                pacE.correo = txtC.Text;
                pacN.InsertarP(pacE);
                GridViewPacientes.EditIndex = -1;
                mostrar();
            }
        }

        protected void GridViewPacientes_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            GridViewPacientes.PageIndex = e.NewPageIndex;
            mostrar();
        }

        protected void GridViewPacientes_RowEditing(object sender, GridViewEditEventArgs e)
        {
            GridViewPacientes.EditIndex = e.NewEditIndex;
            mostrar();
        }

        protected void GridViewPacientes_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int a = e.RowIndex;
            TextBox txtCod = (TextBox)GridViewPacientes.Rows[a].FindControl("txtId");
            TextBox txtDn = (TextBox)GridViewPacientes.Rows[a].FindControl("txtDni");
            TextBox txtNa = (TextBox)GridViewPacientes.Rows[a].FindControl("txtNom");
            TextBox txtTelf = (TextBox)GridViewPacientes.Rows[a].FindControl("txtTel");
            TextBox txtDr = (TextBox)GridViewPacientes.Rows[a].FindControl("txtDir");
            TextBox txtCo = (TextBox)GridViewPacientes.Rows[a].FindControl("txtCor");

            pacE.id_paciente = int.Parse(txtCod.Text);
            pacE.dni = txtDn.Text;
            pacE.nombres = txtNa.Text;
            pacE.telefono = txtTelf.Text;
            pacE.direccion = txtDr.Text;
            pacE.correo = txtCo.Text;
            pacN.ActualizarP(pacE);
            GridViewPacientes.EditIndex = -1;
            mostrar();
        }

        protected void GridViewPacientes_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            GridViewPacientes.EditIndex = -1;
            mostrar();
        }

        protected void GridViewPacientes_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int a = e.RowIndex;
            int xcod = int.Parse(GridViewPacientes.DataKeys[a].Value.ToString());
            pacE.id_paciente = xcod;
            pacN.EliminarP(pacE);
            GridViewPacientes.EditIndex = -1;
            mostrar();
        }

        protected void GridViewPacientes_SelectedIndexChanged(object sender, EventArgs e)
        {

        }
    }
}