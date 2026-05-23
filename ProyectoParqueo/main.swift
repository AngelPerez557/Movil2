import Foundation

let parqueo = Parqueo(nombre: "Parqueo El Centro", tarifaHora: 20.0)
let reporte = ReporteParqueo(parqueo: parqueo)

print("PARQUEO: \(parqueo.nombre)")

for numero in 1...5 {
    parqueo.agregarEspacio(espacio: Espacio(numero: numero))
}

func leerTexto(_ mensaje: String) -> String {
    while true {
        print(mensaje, terminator: "")
        if let valor = readLine()?.trimmingCharacters(in: .whitespacesAndNewlines), !valor.isEmpty {
            return valor
        }
        print("Entrada invalida. Intenta de nuevo.")
    }
}

func leerEntero(_ mensaje: String) -> Int {
    while true {
        let texto = leerTexto(mensaje)
        if let valor = Int(texto) {
            return valor
        }
        print("Debes escribir un numero entero valido.")
    }
}

var continuar = true

while continuar {
    print("\n=== MENU DE PARQUEO ===")
    print("1. Ingresar vehiculo")
    print("2. Retirar vehiculo")
    print("3. Mostrar vehiculos dentro")
    print("4. Mostrar espacios disponibles")
    print("5. Mostrar espacios ocupados")
    print("6. Mostrar total recaudado")
    print("7. Mostrar historial de tickets")
    print("8. Mostrar resumen de espacios")
    print("0. Salir")

    let opcion = leerEntero("Seleccione una opcion: ")

    switch opcion {
    case 1:
        let placa = leerTexto("Placa: ")
        let marca = leerTexto("Marca: ")
        let color = leerTexto("Color: ")
        let tipo = leerTexto("Tipo: ")
        let horaEntrada = leerEntero("Hora de entrada (0-23): ")
        let vehiculo = Vehiculo(placa: placa, marca: marca, color: color, tipo: tipo)
        parqueo.ingresarVehiculo(vehiculo: vehiculo, horaEntrada: horaEntrada)

    case 2:
        let placa = leerTexto("Placa del vehiculo a retirar: ")
        let horaSalida = leerEntero("Hora de salida (0-23): ")
        parqueo.retirarVehiculo(placa: placa, horaSalida: horaSalida)

    case 3:
        parqueo.mostrarVehiculosDentro()

    case 4:
        reporte.mostrarEspaciosDisponibles()

    case 5:
        reporte.mostrarEspaciosOcupados()

    case 6:
        reporte.mostrarTotalRecaudado()

    case 7:
        parqueo.mostrarHistorialTickets()

    case 8:
        print("ESPACIOS RESUMEN:")
        print("Ocupados: \(parqueo.contarEspaciosOcupados())")
        print("Disponibles: \(parqueo.contarEspaciosDisponibles())")

    case 0:
        continuar = false
        print("Saliendo del sistema...")

    default:
        print("Opcion invalida.")
    }
}