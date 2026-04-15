//
//  TeamSortService.swift
//  PanQueso
//

import Foundation

enum TeamSortService {
    /// Reparte jugadores en dos equipos iguales. Si hay ≥2 porteros marcados, uno va a cada equipo;
    /// los porteros extra se mezclan con el resto y se reparten al azar manteniendo el balance.
    static func distribute(players: [Player]) -> (equipoA: [Player], equipoB: [Player]) {
        let total = players.count
        guard total > 0, total % 2 == 0 else { return ([], []) }

        let half = total / 2
        var equipoA: [Player] = []
        var equipoB: [Player] = []

        let porteros = players.filter(\.esPortero).shuffled()
        let noPorteros = players.filter { !$0.esPortero }

        var resto: [Player]

        if porteros.count >= 2 {
            equipoA.append(porteros[0])
            equipoB.append(porteros[1])
            resto = Array(porteros.dropFirst(2)) + noPorteros
            resto.shuffle()
        } else if porteros.count == 1 {
            if Bool.random() {
                equipoA.append(porteros[0])
            } else {
                equipoB.append(porteros[0])
            }
            resto = noPorteros
            resto.shuffle()
        } else {
            resto = players.shuffled()
        }

        let cuposA = half - equipoA.count
        let cuposB = half - equipoB.count
        guard cuposA + cuposB == resto.count, cuposA >= 0, cuposB >= 0 else {
            return (equipoA, equipoB)
        }

        equipoA.append(contentsOf: resto.prefix(cuposA))
        equipoB.append(contentsOf: resto.suffix(cuposB))

        return (equipoA, equipoB)
    }
}
