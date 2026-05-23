import Foundation

final class Espacio {
    let numero: Int
    private(set) var ocupado: Bool
    private(set) var vehiculo: Vehiculo?

    init(numero: Int, ocupado: Bool = false, vehiculo: Vehiculo? = nil) {
        self.numero = numero
        self.ocupado = ocupado
        self.vehiculo = vehiculo
    }

    func ocupar(vehiculo: Vehiculo) {
        self.vehiculo = vehiculo
        ocupado = true
    }

    func liberar() {
        vehiculo = nil
        ocupado = false
    }

    func mostrarEspacio() {
        let estado = ocupado ? "Ocupado" : "Disponible"
        print("Espacio \(numero) - \(estado)")
        if let vehiculo {
            print("  Vehiculo: \(vehiculo.placa)")
        }
    }
}