import Foundation

struct Vehiculo {
    let placa: String
    let marca: String
    let color: String
    let tipo: String

    func mostrarVehiculo() {
        print("Placa: \(placa)")
        print("Marca: \(marca)")
        print("Color: \(color)")
        print("Tipo: \(tipo)")
    }
}