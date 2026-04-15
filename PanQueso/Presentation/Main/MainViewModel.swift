//
//  MainViewModel.swift
//  PanQueso
//

import Foundation
import Observation

@Observable
@MainActor
final class MainViewModel {
    private let repository: SavedPlayersRepositoryProtocol

    var jugadores: [Player] = []
    var nombreBorrador: String = ""
    var esPorteroBorrador: Bool = false

    var mensajeError: String?

    static let maxJugadores = 22

    init(repository: SavedPlayersRepositoryProtocol) {
        self.repository = repository
    }

    var puedeAñadir: Bool {
        jugadores.count < Self.maxJugadores
    }

    var puedeSortear: Bool {
        let n = jugadores.count
        return n >= 2 && n % 2 == 0 && n <= Self.maxJugadores
    }

    func añadirJugador() {
        let nombre = nombreBorrador.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !nombre.isEmpty else {
            mensajeError = "Escribe un nombre."
            return
        }
        guard puedeAñadir else {
            mensajeError = "Máximo \(Self.maxJugadores) jugadores."
            return
        }
        mensajeError = nil
        let nuevo = Player(
            nombre: nombre,
            esPortero: esPorteroBorrador
        )
        jugadores.append(nuevo)
        nombreBorrador = ""
        esPorteroBorrador = false
    }

    func quitarJugador(id: UUID) {
        jugadores.removeAll { $0.id == id }
    }

    func guardarBorradorEnDispositivo() throws {
        let nombre = nombreBorrador.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !nombre.isEmpty else {
            throw MainViewModelError.nombreVacio
        }
        let nuevo = Player(
            id: UUID(),
            nombre: nombre,
            esPortero: esPorteroBorrador
        )
        try repository.save(nuevo)
        nombreBorrador = ""
        esPorteroBorrador = false
        mensajeError = nil
    }

    func añadirDesdeGuardado(_ player: Player) {
        guard puedeAñadir else {
            mensajeError = "La lista está llena (\(Self.maxJugadores))."
            return
        }
        if jugadores.contains(where: { $0.id == player.id }) {
            mensajeError = "Ese jugador ya está en la lista."
            return
        }
        mensajeError = nil
        jugadores.append(player)
    }
}

enum MainViewModelError: LocalizedError {
    case nombreVacio

    var errorDescription: String? {
        switch self {
        case .nombreVacio:
            return "Escribe un nombre para guardar."
        }
    }
}
