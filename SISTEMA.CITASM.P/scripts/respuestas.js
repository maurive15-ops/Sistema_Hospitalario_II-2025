function getBotResponse(input) {

    // Opción 1: Información sobre el hospital
    if (input == "1") {
        return "Somos un hospital privado con más de 20 años de experiencia, acreditado por la OMS. Contamos con más de 25 especialidades y atención las 24 horas.";
    }

    // Opción 2  Especialidades médicas
    else if (input == "2") {
        return "Nuestras principales especialidades son:<br>" +
            "- Medicina general<br>" +
            "- Pediatría<br>" +
            "- Ginecología<br>" +
            "- Cardiología<br>" +
            "- Neurología<br>" +
            "- Traumatología<br>" +
            "- Odontología<br><br>" +
            "¿Desea saber los horarios o el costo de alguna especialidad?";
    }

    // Opción 3 A Costos y seguros aceptados
    else if (input == "3") {
        return "Trabajamos con los principales seguros médicos. Los costos varían según el tipo de consulta:<br>" +
            "- Consulta general: desde S/. 20<br>" +
            "- Especialidades: desde S/. 35<br>" +
            "- Emergencias: desde S/. 25<br>" +
            "Puede solicitar una cotización detallada llamando al 954673420.";
    }

    // Opción 4 Horarios
    else if (input == "4") {
        return "Nuestros horarios son:<br>" +
            "- Consulta general: 7:00 a.m. - 6:00 p.m.<br>" +
            "- Laboratorio (derivar a asociado): 6:00 a.m. - 5:00 p.m.<br>" +
            "- Emergencias: Atención 24/7.";
    }

    // Opción 5  Contacto
    else if (input == "5") {
        return "📍 Dirección: Av. Aviación #860, San Luis, Lima.<br>" +
            "📞 Teléfono: 954673420<br>" +
            "📧 Correo: feb30_hpnatural@gmail.com<br>" +
            "Funcion con Google Maps proximamente";
    }

    // Opción 6 - Agendar cita
    else if (input == "6") {
        return "Para reservar una cita puedes:<br>" +
            "✔ Usar nuestro sistema (debe iniciar sesión)<br>" +
            "✔ Llamar al +51 954673420<br>" +
            "✔ Acudir personalmente a recepción<br>" +
            "¿Deseas saber los requisitos o la disponibilidad?";
    }

    // Opción 7: Resultados de exámenes
    else if (input == "7") {
        return "Los resultados de exámenes pueden retirarse de forma presencial o descargarse en línea con tu número de identificación y datos personales.";
    }

    // Opción 8 - Requisitos para pacientes nuevos
    else if (input == "8") {
        return "Para registrarte como paciente nuevo necesitas:<br>" +
            "- Documento de identidad<br>" +
            "- Correo electrónico<br>" +
            "- Número de teléfono<br>" +
            "- Dirección o domicilio<br>" +          
            "El registro toma menos de 5 minutos.";
    }

    // Opción 9 Emergencias
    else if (input == "9") {
        return "Si necesitas atención urgente, por favor acude de inmediato a nuestra área de emergencias disponible 24/7.<br>" +
            "📞 Línea directa: 954673420.";
    }

    // Conversaciones naturales
    if (input.toLowerCase() == "hola") {
        return "¡Hola! 😊 Dime un número de la lista para ayudarte.";
    }

    if (input.toLowerCase() == "gracias") {
        return "Siempre a la orden 💙. ¿Puedo ayudarte con algo más?";
    }

    if (input.toLowerCase() == "adios") {
        return "Hasta luego 👋. ¡Que tengas un excelente día!";
    }

    // Respuesta para entradas desconocidas
    return "Lo siento, no entendí tu mensaje. Por favor elige una opción del 1 al 9.";
}
