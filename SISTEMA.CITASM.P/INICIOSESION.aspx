<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="INICIOSESION.aspx.cs" Inherits="SISTEMA.CITASM.P.INICIOSESION" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Login - Sistema de Citas Médicas</title>
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500;700&display=swap" rel="stylesheet"/>
    <link rel="stylesheet" 
      href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css"/>
    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: 'Roboto', Arial, sans-serif;
            background: #f0f4f8;
            background: url('imgFondo/fondo.jpg') no-repeat center center fixed;
            background-size: cover;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        .login-wrapper {
            display: flex;
            width: 900px;
            height: 500px;
            box-shadow: 0 12px 25px rgba(0,0,0,0.15);
            border-radius: 12px;
            overflow: hidden;
            background: #fff;
        }

        .login-left {
            flex: 1;
            background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
            color: #fff;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            padding: 40px;
            text-align: center;
        }

        .login-left h1 {
            font-size: 32px;
            margin-bottom: 10px;
        }

        .login-left p {
            font-size: 16px;
            line-height: 1.5;
        }

        .login-left .icon {
            font-size: 60px;
            margin-bottom: 20px;
        }

        .login-right {
            flex: 1;
            display: flex;
            flex-direction: column;
            justify-content: center;
            padding: 50px 40px;
        }

        .login-right h2 {
            margin-bottom: 30px;
            color: #333;
            font-weight: 700;
            text-align: center;
        }

        .form-group {
            margin-bottom: 20px;
            position: relative;
        }

        .form-group input {
            width: 100%;
            padding: 14px 18px;
            font-size: 15px;
            border-radius: 8px;
            border: 1px solid #ccc;
            outline: none;
            transition: border 0.3s, box-shadow 0.3s;
        }

        .form-group input:focus {
            border-color: #4facfe;
            box-shadow: 0 0 5px rgba(79,172,254,0.5);
        }

        .btn-login {
            width: 100%;
            padding: 14px;
            background: #4facfe;
            color: #fff;
            font-size: 16px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            transition: background 0.3s;
        }

        .btn-login:hover {
            background: #00f2fe;
        }

        .error {
            color: red;
            font-size: 14px;
            margin-bottom: 10px;
            text-align: center;
        }

        .footer-text {
            margin-top: 15px;
            text-align: center;
            font-size: 13px;
            color: #777;
        }

        .footer-text a {
            color: #4facfe;
            text-decoration: none;
        }

        .footer-text a:hover {
            text-decoration: underline;
        }

        /*Chatbot*/
        .chatbot-removible {
            
            position: fixed; 
            bottom: 0; 
            right: 50px; 
            box-shadow: 0 8px 16px 0 rgba(0, 0, 0, 0.2);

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
        <div class="login-wrapper">
            <!-- Lado izquierdo con información y branding -->
            <div class="login-left">
                <div class="icon">🏥</div>
                <h1>Sistema de Citas Médicas</h1>
                <p>Organiza tus consultas médicas de manera fácil y rápida. Accede para gestionar tus citas y pacientes.</p>
            </div>

            <!-- Lado derecho con formulario de login -->
            <div class="login-right">
                <h2>Iniciar Sesión</h2>
                <asp:Label ID="lblError" runat="server" CssClass="error"></asp:Label>

                <div class="form-group">
                    <asp:TextBox ID="txtUsuario" runat="server" Placeholder="Usuario"></asp:TextBox>
                </div>

                <div class="form-group">
                    <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" Placeholder="Contraseña"></asp:TextBox>
                </div>

                <asp:Button ID="btnLogin" runat="server" CssClass="btn-login" Text="Ingresar" OnClick="btnLogin_Click" />

                <div class="footer-text">
                    ¿Olvidaste tu contraseña? <a href="#">Recuperar</a>
                </div>
            </div>
        </div>
    </form>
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
                            <p id="botStarterMessage" class="botText"><span>Cargando...</span></p>
                        </div>

                        <!-- Barra del chatbot-->
                        <div class="chat-bar-input-block">
                            <div id="userInput">
                                <input id="textInput" class="input-box" type="text" name="msg"
                                    placeholder="Ingrese el mensaje" />
                            </div>

                            <div class="chat-bar-icons">
                                <i class="fa fa-fw fa-send"
                                    style="color: #333;"
                                    onclick="sendButton()"></i>
                            </div>
                        </div>

                        <div id="chat-bar-bottom">
                            <p></p>
                        </div>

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

