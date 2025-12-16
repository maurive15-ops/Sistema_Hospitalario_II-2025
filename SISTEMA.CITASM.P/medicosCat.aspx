<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="medicosCat.aspx.cs" Inherits="SISTEMA.CITASM.P.medicosCat" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Sistema Hospitalario - Inicio</title>
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" 
      href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">

    <style>
        /* === Estilo general === */
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background-color: #f0f6fb;
            margin: 0;
            padding: 0;
        }
        * { box-sizing: border-box; }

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

        /* === Menú === */
        nav {
            background-color: #005a9e;
            display: flex;
            justify-content: center;
            padding: 0;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }
        nav ul {
            list-style: none;
            margin: 0;
            padding: 0;
            display: flex;
        }
        nav li { margin: 0; }
        nav a {
            display: block;
            padding: 14px 25px;
            color: #fff;
            text-decoration: none;
            font-weight: 500;
        }
        nav a:hover,
        nav .active {
            background-color: #0078d7;
        }

        /* === Contenedor principal === */
        .container {
            max-width: 1400px;
            margin: auto;
            padding: 30px 20px;
        }

        /* === Panel de contenido === */
        .content-panel {
            background: #fff;
            border-radius: 12px;
            padding: 30px;
            box-shadow: 0 3px 8px rgba(0,0,0,0.15);
        }

        .content-panel h2 {
            text-align: center;
            color: #005a9e;
            border-bottom: 3px solid #0078d7;
            padding-bottom: 10px;
        }

        .intro-text {
            font-size: 16px;
            line-height: 1.6;
            color: #333;
            margin-bottom: 30px;
            text-align: justify;
        }
        #LoginStatus1 {
            position: absolute; 
            top: 20px; 
            right: 20px; 
            font-size: 14px; 
            color: white; 
            cursor: pointer;
        }

        /* === Tarjetas de médicos === */
        .doctor-card {
            border: 1px solid #ccc;
            border-radius: 8px;
            background: #f8f8f8;
            padding: 10px;
            text-align: center;
            width: 220px;
            margin: 10px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
            transition: 0.2s ease;
        }

        .doctor-card:hover {
            transform: translateY(-4px);
            box-shadow: 0 4px 12px rgba(0,0,0,0.2);
        }

        .doctor-card img {
            width: 150px;
            height: 150px;
            border-radius: 8px;
            object-fit: cover;
        }

        .doctor-name {
            font-size: 17px;
            font-weight: bold;
            margin-top: 8px;
        }
        .doctor-specialty {
            font-size: 14px;
            color: #444;
        }
        .doctor-email {
            color: #0078d7;
            font-size: 13px;
        }

        /* === Footer === */
        footer {
            background: #0078d7;
            color: white;
            text-align: center;
            padding: 15px;
            margin-top: 30px;
        }

        /*Chatbot*/
        .chatbot-removible {
            position: fixed;
            bottom: 5px;   /* antes: bottom: 0 */
            right: 30px;    /* un poco más centrado */
            z-index: 9999;  /* asegura que quede por encima */

        }

        /* Estilos del chatbot */
        .removible {
            background-color: rgb(0, 164, 153);
            color: white;
            cursor: pointer;
            padding: 18px;
            width: 350px;
            text-align: left;
            outline: none;
            font-size: 18px;
            border-radius: 10px 10px 0px 0px;
            border: 3px solid white;
            border-bottom: none;

        }

        .content {
            max-height: 0;
            overflow: hidden;
            transition: max-height 0.2s ease-out;
            background-color: #f1f1f1;
        }

        .full-chat-block {
            width: 350px;
            background: white;
            text-align: center;
            overflow: auto;
            scrollbar-width: none;
            height: max-content;
            transition: max-height 0.2s ease-out;
        }

        .outer-container {
            min-height: 500px;
            bottom: 0%;
            position: relative;
        }

        .chat-container {
            max-height: 500px;
            width: 100%;
            position: absolute;
            bottom: 0;
            left: 0;
            scroll-behavior: smooth;
            hyphens: auto;
        }

        .chat-container::-webkit-scrollbar {
            display: none;
        }

        .chat-bar-input-block {
            display: flex;
            float: left;
            box-sizing: border-box;
            justify-content: space-between;
            width: 100%;
            align-items: center;
            background-color: rgb(235, 235, 235);
            border-radius: 10px 10px 0px 0px;
            padding: 10px 0px 10px 10px;
        }

        .chat-bar-icons {
            display: flex;
            justify-content: space-evenly;
            box-sizing: border-box;
            width: 25%;
            float: right;
            font-size: 20px;
        }

        #chat-icon:hover {
            opacity: .7;
        }

        /* Chat bubbles */

        #userInput {
            width: 75%;
        }

        .input-box {
            float: left;
            border: none;
            box-sizing: border-box;
            width: 100%;
            border-radius: 10px;
            padding: 10px;
            font-size: 16px;
            color: #000;
            background-color: white;
            outline: none
        }

        .userText {
            color: white;
            font-family: Helvetica;
            font-size: 16px;
            font-weight: normal;
            text-align: right;
            clear: both;
        }

        .userText span {
            line-height: 1.5em;
            display: inline-block;
            background: #5ca6fa;
            padding: 10px;
            border-radius: 8px;
            border-bottom-right-radius: 2px;
            max-width: 80%;
            margin-right: 10px;
            animation: floatup .5s forwards
        }

        .botText {
            color: #000;
            font-family: Helvetica;
            font-weight: normal;
            font-size: 16px;
            text-align: left;
        }

        .botText span {
            line-height: 1.5em;
            display: inline-block;
            background: #e0e0e0;
            padding: 10px;
            border-radius: 8px;
            border-bottom-left-radius: 2px;
            max-width: 80%;
            margin-left: 10px;
            animation: floatup .5s forwards
        }
        @keyframes floatup {
            from {
                transform: translateY(14px);
                opacity: .0;
            }
            to {
                transform: translateY(0px);
                opacity: 1;
            }
        }

        @media screen and (max-width:600px) {
            .full-chat-block {
                width: 100%;
                border-radius: 0px;
            }
            .chatbot-removible {
                position: fixed;
                bottom: 0;
                right: 0;
                width: 100%;
            }
            .removible {
                width: 100%;
                border: 0px;
                border-top: 3px solid white;
                border-radius: 0px;
            }
        }

    </style>

</head>
<body>

<form id="form1" runat="server">

    <!-- ENCABEZADO -->
    <header>
        <h1>Hospital 30 FEBRERO - Sistema de Gestión Hospitalaria</h1>
        <asp:LoginStatus ID="LoginStatus1" runat="server" LogoutText="Cerrar Sesión" LogoutAction="Redirect" LogoutPageUrl="INICIOSESION.aspx" />
    </header>

    <!-- MENÚ -->
    <nav>
        <ul>
            <li><a href="medicosCat.aspx" class="active">Inicio</a></li>
            <li><a href="TablaPacientes.aspx">Pacientes</a></li>
            <li><a href="CrudRegistrar.aspx">Citas</a></li>
            <li><a href="Medicos.aspx">Médicos</a></li>
            <li><a href="ConsultoriosCRUD.aspx">Consultorios</a></li>
            <li><a href="BuscarCitas.aspx">Buscar</a></li>
            <li><a href="ValidacionesCitas.aspx">Procesos</a></li>
        </ul>
    </nav>

    <!-- CONTENIDO PRINCIPAL -->
    <div class="container">
        <div class="content-panel">
            <h2>Bienvenido al Sistema Hospitalario</h2>

            <p class="intro-text">
                Nuestro sistema de gestión hospitalaria ha sido diseñado para optimizar y modernizar
                los procesos internos de la institución.  
                Aquí podrás administrar la información de los pacientes, registrar citas médicas,
                gestionar los consultorios y visualizar de manera eficiente la base de datos de médicos
                disponibles para la atención.
                <br /><br />
                Este sistema busca mejorar la calidad del servicio, reducir errores manuales, acelerar
                la atención y proporcionar una herramienta intuitiva para todo el personal médico y administrativo.
                Al centralizar los datos en un entorno digital seguro y fácil de usar, logramos una gestión
                más eficiente y confiable.
            </p>

            <h2>Catálogo de Médicos</h2>

            <asp:DataList ID="DataList1"
                          runat="server"
                          RepeatColumns="4"
                          RepeatDirection="Horizontal"
                          CellPadding="10">
                <ItemTemplate>
                    <div class="doctor-card">
                        <img src='<%# ResolveUrl("~/img/" + Eval("IdMedico") + ".jpg") %>' alt="Foto" />
                        <div class="doctor-name">
                            <%# Eval("Nombres") %>
                        </div>
                        <div class="doctor-specialty">
                            <%# Eval("Especialidad") %>
                        </div>
                        <div class="doctor-email">
                            <%# Eval("Email") %>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:DataList>

        </div>
    </div>

</form>

<!-- PIE DE PÁGINA -->
    <footer>
        © 2025 Hospital 30 de Febrero - Sistema de Gestión Hospitalaria
    </footer>
    <!-- CHATBOT -->
    <div class="chatbot-removible">
        <button id="chat-button" type="button" class="removible">Chatea conmigo! 
            <i class="fa fa-fw fa-comments-o" style="color: #fff;"></i>
        </button>

        <div class="content">
            <div class="full-chat-block">
                <div class="outer-container">
                    <div class="chat-container">

                        <!-- Mensajes -->
                        <div id="chatbox">
                            <h5 id="chat-timestamp"></h5>
                            <p id="botStarterMessage" class="botText">
                                <span>Cargando...</span>
                            </p>
                        </div>

                        <!-- Barra del chatbot-->
                        <div class="chat-bar-input-block">
                            <div id="userInput">
                                <input id="textInput" class="input-box" type="text" name="msg"
                                    placeholder="Ingrese el mensaje" />
                            </div>

                            <div class="chat-bar-icons">
                                <i class="fa fa-fw fa-send" style="color: #333;" onclick="sendButton()"></i>
                            </div>
                        </div>

                        <div id="chat-bar-bottom"><p></p></div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script src="scripts/chat.js"></script>
    <script src="scripts/respuestas.js"></script>
</body>
</html>
