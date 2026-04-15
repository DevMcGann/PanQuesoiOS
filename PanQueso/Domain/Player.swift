//
//  Player.swift
//  PanQueso
//

import Foundation

struct Player: Identifiable, Equatable, Hashable {
    let id: UUID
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
