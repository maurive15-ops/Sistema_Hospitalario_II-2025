<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="TablaPacientes.aspx.cs" Inherits="SISTEMA.CITASM.P.TablaPacientes" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Sistema Web Hospital - Consultorios</title> 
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
        
        .grid-container input[type="text"] {
            width: 100%;
            max-width: 150px;
            padding: 6px;
            border: 1px solid #ccc;
            border-radius: 4px;
            font-size: 13px;
        }
        
        .grid-container a {
            color: #000000;
            text-decoration: none;
            font-weight: 500;
            padding: 5px 10px;
            border-radius: 4px;
            transition: background-color 0.2s;
        }
        
        
        /* Botón Grabar especial */
        #lbtnGrabar {
            background-color: #28a745;
            color: white !important;
            padding: 8px 16px;
            border-radius: 5px;
            display: inline-block;
            margin-left: 10px;
            font-weight: bold;
        }
        
        #lbtnGrabar:hover {
            background-color: #218838;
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

        #LoginStatus1 {
            position: absolute; 
            top: 20px; 
            right: 20px; 
            font-size: 14px; 
            color: white; 
            cursor: pointer;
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
            <h1>Hospital 30 FEBRERO - Gestión de Consultorios</h1> 
            <asp:LoginStatus ID="LoginStatus1" runat="server" LogoutText="Cerrar Sesión" LogoutAction="Redirect" LogoutPageUrl="INICIOSESION.aspx" />
        </header> 
        
        <!-- Menú de navegación --> 
        <nav> 
            <ul> 
                <li><a href="medicosCat.aspx">Inicio</a></li> 
                <li><a href="TablaPacientes.aspx" class="active">Pacientes</a></li> 
                <li><a href="CrudRegistrar.aspx">Citas</a></li> 
                <li><a href="Medicos.aspx">Médicos</a></li> 
                <li><a href="ConsultoriosCRUD.aspx">Consultorios</a></li>
                <li><a href="BuscarCitas.aspx">Buscar</a></li>
                <li><a href="ValidacionesCitas.aspx">Procesos</a></li>
            </ul> 
        </nav> 
        <!-- Contenido principal --> 
    <div class="container"> 
        <div class="content-panel"> 
            <h2>Lista de Pacientes</h2> 
        
       <div class="grid-container"> 
       <asp:GridView ID="GridViewPacientes" runat="server"
        
        CssClass="tablaPacientes" 
        AutoGenerateColumns="False" 
        AllowPaging="True"
        DataKeyNames="id_paciente" 
        OnPageIndexChanging="GridViewPacientes_PageIndexChanging"
        OnRowCancelingEdit="GridViewPacientes_RowCancelingEdit"
        OnRowCommand="GridViewPacientes_RowCommand"
        OnRowDeleting="GridViewPacientes_RowDeleting"
        OnRowEditing="GridViewPacientes_RowEditing"
        OnRowUpdating="GridViewPacientes_RowUpdating"
        ShowFooter="True" CellPadding="4" BackColor="White" BorderColor="#3366CC" BorderStyle="None" OnSelectedIndexChanged="GridViewPacientes_SelectedIndexChanged">
        <AlternatingRowStyle BackColor="#C7D3E9" /> 

        <Columns>
            

            <asp:TemplateField HeaderText="ID">
                <EditItemTemplate>
                    <asp:TextBox ID="txtId" runat="server" Text='<%# Bind("id_paciente") %>'></asp:TextBox>
                </EditItemTemplate>
                <FooterTemplate>
                    <asp:TextBox ID="txtId" runat="server" CssClass="inputFooter"></asp:TextBox>
                </FooterTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label1" runat="server" Text='<%# Bind("id_paciente") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>

            <asp:TemplateField HeaderText="DNI">
                <EditItemTemplate>
                    <asp:TextBox ID="txtDni" runat="server" Text='<%# Bind("dni") %>'></asp:TextBox>
                </EditItemTemplate>
                <FooterTemplate>
                    <asp:TextBox ID="txtDni" runat="server" CssClass="inputFooter"></asp:TextBox>
                </FooterTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label2" runat="server" Text='<%# Bind("dni") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>

            <asp:TemplateField HeaderText="NOMBRE">
                <EditItemTemplate>
                    <asp:TextBox ID="txtNom" runat="server" Text='<%# Bind("nombres") %>'></asp:TextBox>
                </EditItemTemplate>
                <FooterTemplate>
                    <asp:TextBox ID="txtNom" runat="server" CssClass="inputFooter"></asp:TextBox>
                </FooterTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label3" runat="server" Text='<%# Bind("nombres") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>

            <asp:TemplateField HeaderText="TELÉFONO">
                <EditItemTemplate>
                    <asp:TextBox ID="txtTel" runat="server" Text='<%# Bind("telefono") %>'></asp:TextBox>
                </EditItemTemplate>
                <FooterTemplate>
                    <asp:TextBox ID="txtTel" runat="server" CssClass="inputFooter"></asp:TextBox>
                </FooterTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label5" runat="server" Text='<%# Bind("telefono") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>

            <asp:TemplateField HeaderText="DIRECCIÓN">
                <EditItemTemplate>
                    <asp:TextBox ID="txtDir" runat="server" Text='<%# Bind("direccion") %>'></asp:TextBox>
                </EditItemTemplate>
                <FooterTemplate>
                    <asp:TextBox ID="txtDir" runat="server" CssClass="inputFooter"></asp:TextBox>
                </FooterTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label6" runat="server" Text='<%# Bind("direccion") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>

            <asp:TemplateField HeaderText="CORREO">
                <EditItemTemplate>
                    <asp:TextBox ID="txtCor" runat="server" Text='<%# Bind("correo") %>'></asp:TextBox>
                </EditItemTemplate>
                <FooterTemplate>
                    <div class="footer-row">
                        <asp:TextBox ID="txtCor" runat="server" Width="198px"></asp:TextBox>
                        <asp:LinkButton ID="LinkButton1" runat="server" CommandName="Ingresar" CssClass="botonRegistrar">Registrar</asp:LinkButton>
                    </div>
                </FooterTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label7" runat="server" Text='<%# Bind("correo") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>

            <asp:CommandField ShowEditButton="True" />
            <asp:CommandField ShowDeleteButton="True" />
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

