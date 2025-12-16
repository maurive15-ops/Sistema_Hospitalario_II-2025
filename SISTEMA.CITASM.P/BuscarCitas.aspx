<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="BuscarCitas.aspx.cs" Inherits="SISTEMA.CITASM.P.BuscarCitas" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Buscar Citas Médicas</title>

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', Arial, sans-serif;
            background-color: #f0f6fb;
        }

        /* === ENCABEZADO === */
        header {
            background-color: #0078d7;
            color: white;
            padding: 20px 0;
            text-align: center;
            box-shadow: 0 2px 5px rgba(0,0,0,0.2);
            position: relative;
        }

        header h1 {
            margin: 0;
            font-size: 28px;
        }

        #LoginStatus1 {
            position: absolute;
            top: 20px;
            right: 20px;
            color: white;
        }

        /* === MENÚ === */
        nav {
            background-color: #005a9e;
            padding: 0;
            display: flex;
            justify-content: center;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }

        nav ul {
            margin: 0;
            padding: 0;
            display: flex;
            list-style: none;
        }

        nav ul li a {
            display: block;
            padding: 14px 25px;
            text-decoration: none;
            color: white;
            transition: 0.3s;
            font-weight: 500;
        }

        nav ul li a:hover,
        nav ul li a.active {
            background-color: #0078d7;
        }

        /* === CONTENEDOR === */
        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 30px 20px;
        }

        /* === PANEL === */
        .content-panel {
            background: white;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 3px 8px rgba(0,0,0,0.15);
        }

        .content-panel h2 {
            text-align: center;
            color: #005a9e;
            border-bottom: 3px solid #0078d7;
            padding-bottom: 10px;
            margin-bottom: 25px;
            font-size: 24px;
        }

        /* === BUSCADOR === */
        .search-box {
            max-width: 600px;
            margin: 0 auto 25px auto;
            text-align: center;
        }

        .search-box label {
            font-size: 16px;
            color: #005a9e;
            font-weight: bold;
        }

        .search-box input[type="text"] {
            width: 80%;
            padding: 10px;
            margin-top: 10px;
            font-size: 16px;
            border: 1px solid #bbb;
            border-radius: 6px;
        }

        .btnBuscar {
            background-color: #0078d7;
            color: white;
            padding: 10px 20px;
            border: none;
            margin-top: 15px;
            border-radius: 6px;
            font-size: 16px;
            cursor: pointer;
            transition: 0.2s;
        }

        .btnBuscar:hover {
            background-color: #005a9e;
        }

        /* === GRIDVIEW === */
        .grid-container {
            overflow-x: auto;
            margin-top: 20px;
        }

        #GridView1 {
            width: 100%;
            border-collapse: collapse;
            border: 1px solid #d0d7e2;
        }

        #GridView1 th {
            background-color: #0078d7;
            color: white;
            padding: 12px;
            font-size: 14px;
        }

        #GridView1 td {
            padding: 12px;
            border-bottom: 1px solid #e3e8ef;
            background: white;
            white-space: nowrap;
        }

        #GridView1 tr:nth-child(even) {
            background: #f8f9fa;
        }

        .gridview-pager a,
        .gridview-pager span {
            padding: 5px 12px;
            border: 1px solid #0078d7;
            border-radius: 4px;
            margin: 2px;
            text-decoration: none;
            color: #0078d7;
        }

        .gridview-pager span {
            background-color: #0078d7;
            color: white;
        }

        /* === FOOTER === */
        footer {
            background-color: #0078d7;
            color: white;
            text-align: center;
            padding: 15px;
            margin-top: 25px;
        }

        /* === RESPONSIVE === */
        @media (max-width: 768px) {
            nav ul { flex-direction: column; }
            .search-box input { width: 100%; }
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">

        <!-- ENCABEZADO -->
        <header>
            <h1>Hospital 30 FEBRERO - Buscar Citas</h1>
            <asp:LoginStatus ID="LoginStatus1" runat="server"
                LogoutText="Cerrar Sesión"
                LogoutAction="Redirect" 
                LogoutPageUrl="INICIOSESION.aspx" />
        </header>

        <!-- MENÚ -->
        <nav>
            <ul>
                <li><a href="medicosCat.aspx">Inicio</a></li>
                <li><a href="TablaPacientes.aspx">Pacientes</a></li>
                <li><a href="CrudRegistrar.aspx">Citas</a></li>
                <li><a href="Medicos.aspx">Médicos</a></li>
                <li><a href="ConsultoriosCRUD.aspx">Consultorios</a></li>
                <li><a href="BuscarCitas.aspx" class="active">Buscar</a></li>
                <li><a href="ValidacionesCitas.aspx">Procesos</a></li>
            </ul>
        </nav>

        <!-- CONTENIDO -->
        <div class="container">
            <div class="content-panel">
                <h2>Búsqueda de Citas por DNI / Paciente / Médico</h2>

                <div class="search-box">
                    <label>Ingrese dato a buscar:</label><br />
                    <asp:TextBox ID="txtBuscar" runat="server" placeholder="Ej: 45879654, José, Cardiología"></asp:TextBox><br />
                    <asp:Button ID="btnBuscar" runat="server" Text="Buscar" CssClass="btnBuscar" OnClick="btnBuscar_Click" />
                </div>

                <!-- RESULTADOS -->
                <div class="grid-container">
                    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False"
    CssClass="table table-bordered table-striped"
    AllowPaging="True" PageSize="10"
    PagerStyle-CssClass="gridview-pager">

    <Columns>

        <asp:BoundField DataField="id" HeaderText="ID" />

        <asp:BoundField DataField="dni" HeaderText="DNI Paciente" />

        <asp:BoundField DataField="paciente" HeaderText="Paciente" />

        <asp:BoundField DataField="medico" HeaderText="Médico" />

        <asp:BoundField DataField="consultorio" HeaderText="Consultorio" />

        <asp:BoundField DataField="fecha" HeaderText="Fecha" 
                        DataFormatString="{0:yyyy-MM-dd}" />

        <asp:BoundField DataField="hora" HeaderText="Hora" />

    </Columns>

</asp:GridView>

                </div>

            </div>
        </div>

    </form>

    <!-- FOOTER -->
    <footer>
        © 2025 Hospital 30 de Febrero - Sistema de Gestión Hospitalaria
    </footer>

</body>
</html>