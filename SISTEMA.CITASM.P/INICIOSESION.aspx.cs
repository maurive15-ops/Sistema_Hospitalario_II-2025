using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace SISTEMA.CITASM.P
{
    public partial class INICIOSESION : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {


            string usuario = txtUsuario.Text.Trim();
            string password = txtPassword.Text.Trim();

            // Obtener las credenciales del web.config
            string adminUser = ConfigurationManager.AppSettings["AdminUser"];
            string adminPass = ConfigurationManager.AppSettings["AdminPassword"];

            // Validar el usuario y la contraseña
            if (usuario == adminUser && password == adminPass)
            {
                // Crear una cookie de autenticación para el usuario
                FormsAuthentication.SetAuthCookie(usuario, false);

                // Redirigir al usuario a la página principal
                Response.Redirect(FormsAuthentication.GetRedirectUrl(usuario, false));
            }
            else
            {
                lblError.Text = "Usuario o contraseña incorrectos.";
            }
        }
    }

}