//
//  SavedPlayersViewModel.swift
//  PanQueso
//

import Foundation
import Observation

@Observable
@MainActor
final class SavedPlayersViewModel {
    private let repository: SavedPlayersRepositoryProtocol

    var jugadores: [Player] = []

    init(repository: SavedPlayersRepositoryProtocol) {
        self.repository = repository
    }

    func recargar() throws {
        jugadores = try repository.fetchAll()
    }

    func eliminar(id: UUID) throws {
        try repository.delete(id: id)
        try recargar()
    }
}
