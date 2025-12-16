<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ValidacionesCitas.aspx.cs" Inherits="SISTEMA.CITASM.P.ValidacionesCitas" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Validación de Citas Médicas</title>

    <!-- COPIA EXACTA DE LOS ESTILOS DE CrudRegistrar.aspx -->
    <style>
        * { box-sizing: border-box; }
        body { font-family: 'Segoe UI', Arial, sans-serif; background-color: #f0f6fb; margin: 0; padding: 0; }
        header { background-color: #0078d7; color: white; padding: 20px 0; text-align: center;
                 box-shadow: 0 2px 5px rgba(0,0,0,0.2);}        
        header h1 { margin: 0; font-size: 28px; letter-spacing: 1px; }

        nav { background-color: #005a9e; display: flex; justify-content: center; padding: 0; }
        nav ul { list-style: none; margin: 0; padding: 0; display: flex; }
        nav ul li a {
            display: block; color: white; text-decoration: none;
            padding: 14px 25px; transition: 0.3s; font-weight: 500;
        }
        nav ul li a:hover, nav ul li a.active { background-color: #0078d7; }

        .container { padding: 30px 20px; max-width: 900px; margin: 0 auto; }

        .content-panel {
            background-color: white; padding: 30px; border-radius: 12px;
            box-shadow: 0 3px 8px rgba(0,0,0,0.15);
        }
        .content-panel h2 {
            color: #005a9e; font-size: 24px; border-bottom: 3px solid #0078d7;
            padding-bottom: 10px; margin-bottom: 25px; text-align: center;
        }

        label { font-weight: bold; color: #005a9e; }
        select, input[type="date"], input[type="time"] {
            width: 100%; padding: 10px; border: 1px solid #ccc;
            border-radius: 4px; margin-bottom: 20px; font-size: 15px;
        }

        #btnValidar {
            background-color: #0078d7; color: white; border: none;
            padding: 12px 20px; border-radius: 5px; cursor: pointer;
            font-weight: bold; width: 100%; font-size: 16px;
        }
        #btnValidar:hover { background-color: #005a9e; }

        #ResultadoPanel {
            margin-top: 25px; padding: 20px; border-radius: 10px;
            background-color: #e3f2fd; font-size: 16px;
            border-left: 6px solid #0078d7;
        }

        footer {
            background-color: #0078d7; color: white; text-align: center;
            padding: 15px; font-size: 13px; margin-top: 30px;
        }
    </style>
</head>

<body>
<form id="form1" runat="server">

    <!-- HEADER -->
    <header>
        <h1>Hospital 30 FEBRERO - Validación de Citas</h1>
        <asp:LoginStatus ID="LoginStatus1" runat="server"
            LogoutText="Cerrar Sesión" LogoutAction="Redirect" LogoutPageUrl="INICIOSESION.aspx" />
    </header>

    <!-- MENÚ -->
    <nav>
        <ul>
            <li><a href="medicosCat.aspx">Inicio</a></li>
            <li><a href="TablaPacientes.aspx">Pacientes</a></li>
            <li><a href="CrudRegistrar.aspx">Citas</a></li>
            <li><a href="Medicos.aspx">Médicos</a></li>
            <li><a href="ConsultoriosCRUD.aspx">Consultorios</a></li>
            <li><a href="BuscarCitas.aspx">Buscar</a></li>
            <li><a href="ValidacionesCitas.aspx" class="active">Procesos</a></li>
        </ul>
    </nav>

    <!-- CONTENIDO -->
    <div class="container">
        <div class="content-panel">
            <h2>Validar Disponibilidad de Cita</h2>

            <!-- Selección -->
            <label>Médico:</label>
            <asp:DropDownList ID="ddlMedico" runat="server"></asp:DropDownList>

            <label>Paciente:</label>
            <asp:DropDownList ID="ddlPaciente" runat="server"></asp:DropDownList>

            <label>Consultorio:</label>
            <asp:DropDownList ID="ddlConsultorio" runat="server"></asp:DropDownList>

            <label>Fecha:</label>
            <asp:TextBox ID="txtFecha" runat="server" TextMode="Date"></asp:TextBox>

            <label>Hora:</label>
            <asp:TextBox ID="txtHora" runat="server" TextMode="Time"></asp:TextBox>

            <!-- Botón validar -->
            <asp:Button ID="btnValidar" runat="server" Text="Validar Cita"
                OnClick="btnValidar_Click" />

            <!-- Resultados -->
            <asp:Panel ID="ResultadoPanel" runat="server" Visible="false">
                <asp:Label ID="lblResultado" runat="server"></asp:Label>
            </asp:Panel>
        </div>
    </div>

</form>

<!-- FOOTER -->
<footer>
    &copy; 2025 Hospital 30 de Febrero - Sistema de Gestión Hospitalaria
</footer>

</body>
</html>