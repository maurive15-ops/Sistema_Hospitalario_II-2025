
// REMOVIBLE

var coll = document.getElementsByClassName("removible");

for (let i = 0; i < coll.length; i++) {
    coll[i].addEventListener("click", function () {
        this.classList.toggle("active");

        var content = this.nextElementSibling;

        if (content.style.maxHeight) {
            content.style.maxHeight = null;
        } else {
            content.style.maxHeight = content.scrollHeight + "px";
        }

    });
}

function getTime() {
    let today = new Date();
    hours = today.getHours();
    minutes = today.getMinutes();

    if (hours < 10) {
        hours = "0" + hours;
    }

    if (minutes < 10) {
        minutes = "0" + minutes;
    }

    let time = hours + ":" + minutes;
    return time;
}

// Mensaje de iniciacion

function firstBotMessage() {
    let firstMessage = 
        "Hola 👋, soy tu asistente virtual del Hospital 30 de Febrero.<br>" +
        "¿En qué puedo ayudarte hoy?<br><br>" +
        "1️⃣ Información sobre el hospital<br>" +
        "2️⃣ Especialidades médicas<br>" +
        "3️⃣ Costos y seguros aceptados<br>" +
        "4️⃣ Horarios de atención<br>" +
        "5️⃣ Ubicación y contacto<br>" +
        "6️⃣ Cómo agendar una cita<br>" +
        "7️⃣ Resultados de exámenes<br>" +
        "8️⃣ Requisitos para pacientes nuevos<br>" +
        "9️⃣ Emergencias médicas";

    document.getElementById("botStarterMessage").innerHTML = '<p class="botText"><span>' + firstMessage + '</span></p>';

    let time = getTime();

    $("#chat-timestamp").append(time);
    document.getElementById("userInput").scrollIntoView(false);
}

firstBotMessage();

// Respuesta
function getHardResponse(userText) {
    let botResponse = getBotResponse(userText);
    let botHtml = '<p class="botText"><span>' + botResponse + '</span></p>';
    $("#chatbox").append(botHtml);

    document.getElementById("chat-bar-bottom").scrollIntoView(true);
}

// Procesamiento
function getResponse() {
    let userText = $("#textInput").val();

    if (userText == "") {
        userText = "Procesando";
    }

    let userHtml = '<p class="userText"><span>' + userText + '</span></p>';

    $("#textInput").val("");
    $("#chatbox").append(userHtml);
    document.getElementById("chat-bar-bottom").scrollIntoView(true);

    setTimeout(() => {
        getHardResponse(userText);
    }, 1000)

}

// Clic en el boton
function buttonSendText(sampleText) {
    let userHtml = '<p class="userText"><span>' + sampleText + '</span></p>';

    $("#textInput").val("");
    $("#chatbox").append(userHtml);
    document.getElementById("chat-bar-bottom").scrollIntoView(true);  
}
function sendButton() {
    getResponse();
}


// Ingrese el mensaje
$("#textInput").keypress(function (e) {
    if (e.which == 13) {
        getResponse();
    }
});
