import Foundation

final class ReporteParqueo {
    let parqueo: Parqueo

    init(parqueo: Parqueo) {
        self.parqueo = parqueo
    }

    func mostrarEspaciosDisponibles() {
        print("ESPACIOS DISPONIBLES:")
        for espacio in parqueo.espacios where !espacio.ocupado {
            print("Espacio \(espacio.numero) - Disponible")
        }
        print("Disponibles: \(parqueo.contarEspaciosDisponibles())")
    }

    func mostrarEspaciosOcupados() {
        print("ESPACIOS OCUPADOS:")
        for espacio in parqueo.espacios where espacio.ocupado {
            print("Espacio \(espacio.numero) - Ocupado")
        }
        print("Ocupados: \(parqueo.contarEspaciosOcupados())")
    }

    func mostrarTotalRecaudado() {
        print("TOTAL RECAUDADO:")
        print("L \(String(format: "%.2f", parqueo.totalRecaudado()))")
    }
}