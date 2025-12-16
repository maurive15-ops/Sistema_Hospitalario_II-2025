<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="CrudRegistrar.aspx.cs" Inherits="SISTEMA.CITASM.P.CrudRegistrar" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Sistema Web Hospital - Citas</title>
    <style>
        /* === Estilo general === */
        * {
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background-color: #f0f6fb;
            margin: 0;
            padding: 0;
        }
        
        /* === Encabezado === */
        header {
            background-color: #0078d7;
            color: white;
            padding: 20px 0;
            text-align: center;
            box-shadow: 0 2px 5px rgba(0,0,0,0.2);
        }
        
        header h1 {
            margin: 0;
            font-size: 28px;
            letter-spacing: 1px;
        }
        
        /* === Menú de navegación === */
        nav {
            background-color: #005a9e;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 0;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }
        
        nav ul {
            list-style: none;
            margin: 0;
            padding: 0;
            display: flex;
        }
        
        nav ul li {
            margin: 0;
        }
        
        nav ul li a {
            display: block;
            color: white;
            text-decoration: none;
            padding: 14px 25px;
            font-weight: 500;
            transition: background-color 0.3s ease;
        }
        
        nav ul li a:hover,
        nav ul li a.active {
            background-color: #0078d7;
        }
        
        /* Anchos mínimos para columnas del GridView */
#GridView1 th:nth-child(1), /* ID Cita */
#GridView1 td:nth-child(1) {
    min-width: 60px;
}

#GridView1 th:nth-child(2), /* DNI Paciente */
#GridView1 td:nth-child(2) {
    min-width: 120px;
}

#GridView1 th:nth-child(3), /* Médico */
#GridView1 td:nth-child(3) {
    min-width: 150px;
}

#GridView1 th:nth-child(4), /* Paciente */
#GridView1 td:nth-child(4) {
    min-width: 150px;
}

#GridView1 th:nth-child(5), /* Fecha */
#GridView1 td:nth-child(5) {
    min-width: 120px;
}

#GridView1 th:nth-child(6), /* Hora */
#GridView1 td:nth-child(6) {
    min-width: 100px;
}

#GridView1 th:nth-child(7), /* Especialidad */
#GridView1 td:nth-child(7) {
    min-width: 150px;
}

#GridView1 th:nth-child(8), /* Consultorio */
#GridView1 td:nth-child(8) {
    min-width: 120px;
}
        /* === Contenedor principal === */
        .container {
            padding: 30px 20px;
            max-width: 1400px;
            margin: 0 auto;
        }
        
        /* === Panel de contenido === */
        .content-panel {
            background-color: #ffffff;
            border-radius: 12px;
            box-shadow: 0 3px 8px rgba(0,0,0,0.15);
            padding: 30px;
            margin-bottom: 20px;
        }
        
        .content-panel h2 {
            color: #005a9e;
            margin: 0 0 25px 0;
            font-size: 24px;
            border-bottom: 3px solid #0078d7;
            padding-bottom: 10px;
            text-align: center;
        }
        
        /* === Contenedor del GridView === */
        .grid-container {
            overflow-x: auto;
            margin-top: 20px;
        }
        
        /* === Estilos para el GridView === */
        .grid-container table {
            width: 100% !important;
            border-collapse: collapse;
            font-size: 14px;
        }
        
        .grid-container table td,
        .grid-container table th {
            padding: 12px 8px;
            white-space: nowrap;
        }
        
        .grid-container input[type="text"],
        .grid-container input[type="number"],
        .grid-container input[type="date"],
        .grid-container input[type="time"] {
            width: 100%;
            max-width: 150px;
            padding: 6px;
            border: 1px solid #ccc;
            border-radius: 4px;
            font-size: 13px;
        }
        
        .grid-container a {
            color: #0078d7;
            text-decoration: none;
            font-weight: 500;
            padding: 5px 10px;
            border-radius: 4px;
            transition: background-color 0.2s;
            display: inline-block;
        }
        
        .grid-container a:hover {
            background-color: #e3f2fd;
        }
        
        /* Botones especiales */
        #LinkButton1 {
            background-color: #28a745 !important;
            color: white !important;
            padding: 8px 16px;
            border-radius: 5px;
            font-weight: bold;
            margin-left: 10px;
        }
        
        #LinkButton1:hover {
            background-color: #218838 !important;
        }
        
        #LinkButton2 {
            background-color: #007bff !important;
            color: white !important;
            padding: 8px 16px;
            border-radius: 5px;
            font-weight: bold;
            margin-left: 10px;
        }
        
        #LinkButton2:hover {
            background-color: #0056b3 !important;
        }
        
        /* Tabla interna en el footer */
        .grid-container .auto-style1 {
            width: 100%;
            border: none;
        }
        
        .grid-container .auto-style1 td {
            padding: 2px;
            border: none;
        }
        
        /* === Pie de página === */
        footer {
            background-color: #0078d7;
            color: white;
            text-align: center;
            padding: 15px;
            font-size: 13px;
            margin-top: 30px;
        }
        
        /* === Estilos del GridView personalizados === */
        #GridView1 {
            background-color: white;
            border: 1px solid #ddd;
        }
        
        #GridView1 th {
            background-color: #0078d7;
            color: white;
            font-weight: bold;
            padding: 12px 8px;
        }
        
        #GridView1 tr:nth-child(even) {
            background-color: #f8f9fa;
        }
        
        
        #GridView1 tfoot td {
            background-color: #005a9e;
            color: white;
            font-weight: bold;
            padding: 12px 8px;
        }
        
        /* Paginación */
        .gridview-pager {
            background-color: #f0f6fb;
            text-align: center;
            padding: 10px;
        }
        
        .gridview-pager a,
        .gridview-pager span {
            padding: 5px 10px;
            margin: 0 2px;
            border: 1px solid #0078d7;
            border-radius: 4px;
            text-decoration: none;
            color: #0078d7;
        }

        #LoginStatus1 {
            position: absolute; 
            top: 20px; 
            right: 20px; 
            font-size: 14px; 
            color: white; 
            cursor: pointer;
        }
        
        .gridview-pager a:hover {
            background-color: #0078d7;
            color: white;
        }
        
        .gridview-pager span {
            background-color: #0078d7;
            color: white;
        }
        


        /* === Ajuste responsivo === */
        @media (max-width: 768px) {
            nav ul {
                flex-direction: column;
                text-align: center;
            }
            
            nav ul li a {
                padding: 12px 0;
                border-bottom: 1px solid rgba(255, 255, 255, 0.2);
            }
            
            .content-panel {
                padding: 20px 15px;
            }
            
            header h1 {
                font-size: 20px;
            }
            
            .grid-container table {
                font-size: 12px;
            }
            
            .grid-container table td,
            .grid-container table th {
                padding: 8px 5px;
            }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <!-- Encabezado principal -->
        <header>
            <h1>Hospital 30 FEBRERO - Gestión de Citas</h1>
            <asp:LoginStatus ID="LoginStatus1" runat="server" LogoutText="Cerrar Sesión" LogoutAction="Redirect" LogoutPageUrl="INICIOSESION.aspx" />
        </header>
        
        <!-- Menú de navegación -->
        <nav>
            <ul>
                <li><a href="medicosCat.aspx">Inicio</a></li>
                <li><a href="TablaPacientes.aspx">Pacientes</a></li>
                <li><a href="CrudRegistrar.aspx" class="active">Citas</a></li>
                <li><a href="Medicos.aspx">Médicos</a></li>
                <li><a href="ConsultoriosCRUD.aspx">Consultorios</a></li>
                <li><a href="BuscarCitas.aspx">Buscar</a></li>
                <li><a href="ValidacionesCitas.aspx">Procesos</a></li>
            </ul>
        </nav>
        
        <!-- Contenido principal -->
        <div class="container">
            <div class="content-panel">
                <h2>Lista de Citas Médicas</h2>
                
                <div class="grid-container">
                   <asp:GridView ID="GridView1" runat="server" 
                    PagerStyle-CssClass="gridview-pager" 
                    AutoGenerateColumns="False" 
                    AllowPaging="True" 
                    DataKeyNames="id" 
                    OnPageIndexChanging="GridView1_PageIndexChanging" 
                    OnRowCancelingEdit="GridView1_RowCancelingEdit" 
                    OnRowCommand="GridView1_RowCommand" 
                    OnRowDeleting="GridView1_RowDeleting" 
                    OnRowEditing="GridView1_RowEditing" 
                    OnRowUpdating="GridView1_RowUpdating" 
                    PageSize="8" 
                    ShowFooter="True" BorderColor="#3366CC" BorderStyle="None" OnSelectedIndexChanged="GridView1_SelectedIndexChanged">
                    <AlternatingRowStyle BackColor="#C7D3E9" />
    
<Columns>

    <asp:TemplateField HeaderText="ID Cita">
        <ItemTemplate>
            <asp:Label ID="Label1" runat="server" Text='<%# Eval("id") %>'></asp:Label>
        </ItemTemplate>
        <FooterTemplate>
            <!-- Sin búsqueda -->
        </FooterTemplate>
    </asp:TemplateField>

    <asp:TemplateField HeaderText="DNI Paciente">
        <ItemTemplate>
            <asp:Label ID="lblDniPaciente" runat="server" Text='<%# Eval("dni_paciente") %>'></asp:Label>
        </ItemTemplate>
        <FooterTemplate>
            <asp:DropDownList ID="ddlDniPaciente" runat="server"></asp:DropDownList>
        </FooterTemplate>
    </asp:TemplateField>

    <asp:TemplateField HeaderText="Médico">
        <ItemTemplate>
            <asp:Label ID="lblIdMedicoItem" runat="server" Visible="false" Text='<%# Eval("IdMedico") %>'></asp:Label>
            <asp:Label ID="Label2" runat="server" Text='<%# Eval("Medicos") %>'></asp:Label>
        </ItemTemplate>
        <FooterTemplate>
            <asp:DropDownList ID="ddlMedico" runat="server"></asp:DropDownList>
        </FooterTemplate>
    </asp:TemplateField>

    <asp:TemplateField HeaderText="Paciente">
        <ItemTemplate>
            <asp:Label ID="lblIdPacienteItem" runat="server" Visible="false" Text='<%# Eval("id_paciente") %>'></asp:Label>
            <asp:Label ID="Label3" runat="server" Text='<%# Eval("paciente") %>'></asp:Label>
        </ItemTemplate>
        <FooterTemplate>
            <!-- Sin búsqueda -->
        </FooterTemplate>
    </asp:TemplateField>

    <asp:TemplateField HeaderText="Fecha">
        <ItemTemplate>
            <asp:Label ID="Label4" runat="server" Text='<%# Eval("fecha", "{0:yyyy-MM-dd}") %>'></asp:Label>
        </ItemTemplate>
        <EditItemTemplate>
            <asp:TextBox ID="txtEditFecha" runat="server" Text='<%# Bind("fecha", "{0:yyyy-MM-dd}") %>' TextMode="Date"></asp:TextBox>
        </EditItemTemplate>
        <FooterTemplate>
            <asp:TextBox ID="txtFecha" runat="server" TextMode="Date"></asp:TextBox>
        </FooterTemplate>
    </asp:TemplateField>

    <asp:TemplateField HeaderText="Hora">
        <ItemTemplate>
            <asp:Label ID="Label5" runat="server" Text='<%# Eval("hora") %>'></asp:Label>
        </ItemTemplate>
        <EditItemTemplate>
            <asp:TextBox ID="txtEditHora" runat="server" Text='<%# Bind("hora") %>' TextMode="Time"></asp:TextBox>
        </EditItemTemplate>
        <FooterTemplate>
            <table class="auto-style1">
                <tr>
                    <td>
                        <asp:TextBox ID="txtHora" runat="server" TextMode="Time"></asp:TextBox>
                    </td>
                    <td>
                        <strong>
                        <asp:LinkButton ID="LinkButton1" runat="server" CommandName="Insertar" ForeColor="Black">Grabar</asp:LinkButton>
                        </strong>
                    </td>
                </tr>
            </table>
        </FooterTemplate>
    </asp:TemplateField>

    <asp:TemplateField HeaderText="Especialidad">
        <ItemTemplate>
            <asp:Label ID="lblIdConsultorioItem" runat="server" Visible="false" Text='<%# Eval("id_consultorio") %>'></asp:Label>
            <asp:Label ID="LabelEsp" runat="server" Text='<%# Eval("especialidad_asignada") %>'></asp:Label>
        </ItemTemplate>
        <FooterTemplate>
            <!-- Sin búsqueda -->
        </FooterTemplate>
    </asp:TemplateField>

    <asp:TemplateField HeaderText="Consultorio">
        <ItemTemplate>
            <asp:Label ID="LabelCons" runat="server" Text='<%# Eval("num_consultorio") %>'></asp:Label>
        </ItemTemplate>
        <FooterTemplate>
            <asp:DropDownList ID="ddlConsultorio" runat="server"></asp:DropDownList>
        </FooterTemplate>
    </asp:TemplateField>

    <asp:CommandField ShowEditButton="True" HeaderText="Editar" ButtonType="Link">
        <ControlStyle ForeColor="#0078d7" />
    </asp:CommandField>

    <asp:CommandField ShowDeleteButton="True" HeaderText="Eliminar" ButtonType="Link">
        <ControlStyle ForeColor="#dc3545" />
    </asp:CommandField>

</Columns>
             <FooterStyle BackColor="#448EF2" ForeColor="White" Font-Bold="True" /> 
             <HeaderStyle BackColor="#3366FF" Font-Bold="True" ForeColor="White" /> 
             <PagerStyle BackColor="#66CCFF" ForeColor="#003399" HorizontalAlign="Center" /> 
             <RowStyle BackColor="White" ForeColor="#003399" /> 
             <SelectedRowStyle BackColor="#009999" Font-Bold="True" ForeColor="#CCFF99" /> 
             <SortedAscendingCellStyle BackColor="#EDF6F6" /> 
             <SortedAscendingHeaderStyle BackColor="#0D4AC4" /> 
             <SortedDescendingCellStyle BackColor="#D6DFDF" /> 
             <SortedDescendingHeaderStyle BackColor="#002876" />

    <PagerStyle CssClass="gridview-pager" />

</asp:GridView>

                </div>
            </div>
        </div>
    </form>
    
    <!-- Pie de página -->
    <footer>
        &copy; 2025 Hospital 30 de Febrero - Sistema de Gestión Hospitalaria
    </footer>
</body>
</html>
