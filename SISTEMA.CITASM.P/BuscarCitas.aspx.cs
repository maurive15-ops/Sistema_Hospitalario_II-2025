using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace SISTEMA.CITASM.P
{
    public partial class BuscarCitas : System.Web.UI.Page
    {
        BuscarCitasDataContext bc = new BuscarCitasDataContext(System.Configuration.ConfigurationManager.ConnectionStrings["DB_CitasMedicas1ConnectionString"].ConnectionString);
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        

        protected void btnBuscar_Click(object sender, EventArgs e)
        {
            string dato = txtBuscar.Text.Trim();

            // ================================
            //  Consulta base a la tabla citas
            // ================================
            var consulta =
                from c in bc.tb_citas
                join p in bc.paciente on c.id_paciente equals p.id_paciente
                join m in bc.Medicos on c.IdMedico equals m.IdMedico
                join co in bc.Consultorio on c.id_consultorio equals co.id_consultorio
                select new
                {
                    id = c.id,
                    dni = p.dni,
                    paciente = p.nombres,
                    medico = m.Nombres,
                    consultorio = co.num_consultorio,
                    fecha = c.fecha,
                    hora = c.hora
                };

            // ================================
            //     FILTROS SIN IsNullOrEmpty
            // ================================
            if (dato != "")
            {
                consulta =
                    from x in consulta
                    where
                        x.dni.Contains(dato) ||
                        x.paciente.Contains(dato)
                    select x;
            }

            // ================================
            //     CARGAR RESULTADO AL GRID
            // ================================
            GridView1.DataSource = consulta.ToList();
            GridView1.DataBind();
        }
    }
}