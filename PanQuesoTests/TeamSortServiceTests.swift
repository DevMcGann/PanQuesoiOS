//
//  TeamSortServiceTests.swift
//  PanQuesoTests
//

import Testing
@testable import PanQueso

struct TeamSortServiceTests {

    @Test func reparteMitadYMitad() {
        let jugadores = (1 ... 10).map { Player(nombre: "J\($0)", esPortero: false) }
        let (a, b) = TeamSortService.distribute(players: jugadores)
        #expect(a.count == 5 && b.count == 5)
        let todos = Set(a.map(\.id)).union(b.map(\.id))
        #expect(todos.count == 10)
    }

    @Test func dosPorterosVanUnoACadaEquipo() {
        let p1 = Player(nombre: "P1", esPortero: true)
        let p2 = Player(nombre: "P2", esPortero: true)
        let resto = (1 ... 6).map { Player(nombre: "C\($0)", esPortero: false) }
        let todos = [p1, p2] + resto

        for _ in 0 ..< 50 {
            let (a, b) = TeamSortService.distribute(players: todos)
            #expect(a.count == 4 && b.count == 4)
            let porterosA = a.filter(\.esPortero).count
            let porterosB = b.filter(\.esPortero).count
            #expect(porterosA == 1 && porterosB == 1)
        }
    }

    @Test func imparDevuelveVacío() {
        let jugadores = [Player(nombre: "A"), Player(nombre: "B"), Player(nombre: "C")]
        let (a, b) = TeamSortService.distribute(players: jugadores)
        #expect(a.isEmpty && b.isEmpty)
    }
}
