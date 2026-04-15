//
//  SortViewModel.swift
//  PanQueso
//

import Foundation
import Observation

@Observable
@MainActor
final class SortViewModel {
    let jugadores: [Player]

    private(set) var equipoA: [Player] = []
    private(set) var equipoB: [Player] = []

    init(jugadores: [Player]) {
        self.jugadores = jugadores
    }

    func sortear() {
        let resultado = TeamSortService.distribute(players: jugadores)
        equipoA = resultado.equipoA
        equipoB = resultado.equipoB
    }
}
