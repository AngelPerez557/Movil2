import Foundation

final class Parqueo {
    let nombre: String
    private(set) var espacios: [Espacio]
    private(set) var tickets: [TicketParqueo]
    let tarifaHora: Double

    init(nombre: String, tarifaHora: Double) {
        self.nombre = nombre
        self.tarifaHora = tarifaHora
        espacios = []
        tickets = []
    }

    func agregarEspacio(espacio: Espacio) {
        espacios.append(espacio)
    }

    func mostrarEspacios() {
        print("ESPACIOS DEL PARQUEO:")
        for espacio in espacios {
            espacio.mostrarEspacio()
        }
    }

    func buscarEspacioDisponible() -> Espacio? {
        espacios.first { !$0.ocupado }
    }

    func ingresarVehiculo(vehiculo: Vehiculo, horaEntrada: Int) {
        guard !vehiculo.placa.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            print("ERROR: La placa no puede estar vacia.")
            return
        }

        guard !tickets.contains(where: { $0.activo && $0.vehiculo.placa.uppercased() == vehiculo.placa.uppercased() }) else {
            print("ERROR: El vehiculo con placa \(vehiculo.placa) ya se encuentra dentro del parqueo.")
            return
        }

        guard let espacioDisponible = buscarEspacioDisponible() else {
            print("ERROR: No hay espacios disponibles.")
            return
        }

        espacioDisponible.ocupar(vehiculo: vehiculo)
        let ticket = TicketParqueo(numeroTicket: tickets.count + 1, vehiculo: vehiculo, espacio: espacioDisponible, horaEntrada: horaEntrada)
        tickets.append(ticket)

        print("Vehiculo ingresado correctamente.")
        vehiculo.mostrarVehiculo()
        print("Espacio asignado: \(espacioDisponible.numero)")
        print("Hora de entrada: \(horaEntrada):00")
    }

    func retirarVehiculo(placa: String, horaSalida: Int) {
        guard let indice = tickets.firstIndex(where: { $0.activo && $0.vehiculo.placa.uppercased() == placa.uppercased() }) else {
            print("ERROR: El vehiculo con placa \(placa) no esta dentro del parqueo.")
            return
        }

        let ticket = tickets[indice]

        guard horaSalida >= ticket.horaEntrada else {
            print("ERROR: La hora de salida no puede ser menor que la hora de entrada.")
            return
        }

        ticket.registrarSalida(horaSalida: horaSalida, tarifaHora: tarifaHora)
        ticket.espacio.liberar()

        let horas = max(1, horaSalida - ticket.horaEntrada)
        print("SALIDA REGISTRADA")
        print("Placa: \(ticket.vehiculo.placa)")
        print("Espacio: \(ticket.espacio.numero)")
        print("Hora entrada: \(ticket.horaEntrada):00")
        print("Hora salida: \(horaSalida):00")
        print("Horas: \(horas)")
        print("Total a pagar: L \(String(format: "%.2f", ticket.totalPagar))")
    }

    func mostrarVehiculosDentro() {
        print("VEHICULOS DENTRO:")
        let vehiculosDentro = tickets.filter { $0.activo }
        if vehiculosDentro.isEmpty {
            print("No hay vehiculos dentro del parqueo.")
            return
        }

        for ticket in vehiculosDentro {
            print("Placa: \(ticket.vehiculo.placa)")
            print("Marca: \(ticket.vehiculo.marca)")
            print("Espacio: \(ticket.espacio.numero)")
        }
    }

    func mostrarHistorialTickets() {
        print("HISTORIAL DE TICKETS:")
        if tickets.isEmpty {
            print("No hay tickets registrados.")
            return
        }

        for ticket in tickets {
            ticket.mostrarTicket()
        }
    }

    func totalRecaudado() -> Double {
        tickets.reduce(0) { parcial, ticket in
            parcial + ticket.totalPagar
        }
    }

    func contarEspaciosDisponibles() -> Int {
        espacios.filter { !$0.ocupado }.count
    }

    func contarEspaciosOcupados() -> Int {
        espacios.filter { $0.ocupado }.count
    }
}