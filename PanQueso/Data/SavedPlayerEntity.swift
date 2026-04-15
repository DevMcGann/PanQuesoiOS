//
//  SavedPlayerEntity.swift
//  PanQueso
//

import Foundation
import SwiftData

@Model
final class SavedPlayerEntity {
    @Attribute(.unique) var id: UUID
    var nombre: String
    var esPortero: Bool
    var esDelantero: Bool
    var esDefensor: Bool
    var esMedio: Bool

    init(
        id: UUID = UUID(),
        nombre: String,
        esPortero: Bool = false,
        esDelantero: Bool = false,
        esDefensor: Bool = false,
        esMedio: Bool = false
    ) {
        self.id = id
        self.nombre = nombre
        self.esPortero = esPortero
        self.esDelantero = esDelantero
        self.esDefensor = esDefensor
        self.esMedio = esMedio
    }
}

extension SavedPlayerEntity {
    func toPlayer() -> Player {
        Player(
            id: id,
            nombre: nombre,
            esPortero: esPortero,
            esDelantero: esDelantero,
            esDefensor: esDefensor,
            esMedio: esMedio
        )
    }

    func apply(from player: Player) {
        nombre = player.nombre
        esPortero = player.esPortero
        esDelantero = player.esDelantero
        esDefensor = player.esDefensor
        esMedio = player.esMedio
    }
}

extension Player {
    init(entity: SavedPlayerEntity) {
        self.init(
            id: entity.id,
            nombre: entity.nombre,
            esPortero: entity.esPortero,
            esDelantero: entity.esDelantero,
            esDefensor: entity.esDefensor,
            esMedio: entity.esMedio
        )
    }
}
