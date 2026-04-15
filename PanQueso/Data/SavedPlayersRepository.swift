//
//  SavedPlayersRepository.swift
//  PanQueso
//

import Foundation
import SwiftData

protocol SavedPlayersRepositoryProtocol {
    func fetchAll() throws -> [Player]
    func save(_ player: Player) throws
    func delete(id: UUID) throws
}

final class SavedPlayersRepository: SavedPlayersRepositoryProtocol {
    private let modelContext: ModelContext

    init(modelContext: ModelContext) {
        self.modelContext = modelContext
    }

    func fetchAll() throws -> [Player] {
        let descriptor = FetchDescriptor<SavedPlayerEntity>(
            sortBy: [SortDescriptor(\.nombre, comparator: .localizedStandard)]
        )
        let entities = try modelContext.fetch(descriptor)
        return entities.map { Player(entity: $0) }
    }

    func save(_ player: Player) throws {
        let id = player.id
        let descriptor = FetchDescriptor<SavedPlayerEntity>(
            predicate: #Predicate { $0.id == id }
        )
        if let existing = try modelContext.fetch(descriptor).first {
            existing.apply(from: player)
        } else {
            let entity = SavedPlayerEntity(
                id: player.id,
                nombre: player.nombre,
                esPortero: player.esPortero,
                esDelantero: player.esDelantero,
                esDefensor: player.esDefensor,
                esMedio: player.esMedio
            )
            modelContext.insert(entity)
        }
        try modelContext.save()
    }

    func delete(id: UUID) throws {
        let descriptor = FetchDescriptor<SavedPlayerEntity>(
            predicate: #Predicate { $0.id == id }
        )
        if let entity = try modelContext.fetch(descriptor).first {
            modelContext.delete(entity)
            try modelContext.save()
        }
    }
}
