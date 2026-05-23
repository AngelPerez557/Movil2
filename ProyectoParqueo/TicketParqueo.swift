import Foundation

final class TicketParqueo {
    let numeroTicket: Int
    let vehiculo: Vehiculo
    let espacio: Espacio
    let horaEntrada: Int
    private(set) var horaSalida: Int?
    private(set) var totalPagar: Double
    private(set) var activo: Bool

    init(numeroTicket: Int, vehiculo: Vehiculo, espacio: Espacio, horaEntrada: Int) {
        self.numeroTicket = numeroTicket
        self.vehiculo = vehiculo
        self.espacio = espacio
        self.horaEntrada = horaEntrada
        horaSalida = nil
        totalPagar = 0
        activo = true
    }

    func registrarSalida(horaSalida: Int, tarifaHora: Double) {
        guard activo else { return }
        self.horaSalida = horaSalida
        totalPagar = calcularPago(tarifaHora: tarifaHora)
        activo = false
    }

    func calcularPago(tarifaHora: Double) -> Double {
        guard let horaSalida else { return 0 }
        let horasEstacionado = max(1, horaSalida - horaEntrada)
        return Double(horasEstacionado) * tarifaHora
    }

    func mostrarTicket() {
        print("Ticket #\(numeroTicket)")
        vehiculo.mostrarVehiculo()
        print("Espacio: \(espacio.numero)")
        print("Hora entrada: \(horaEntrada):00")
        if let horaSalida {
            print("Hora salida: \(horaSalida):00")
            print("Total a pagar: L \(String(format: "%.2f", totalPagar))")
        }
    }
}