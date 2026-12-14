// Changes tactics as the fight goes on: aggressive while its armor is good, careful
// once it's hurt, and desperate at the end.

config(scanner: 4, weapon: 3, armor: 2, engine: 2, heatsinks: 1)

protocol Tactic {
    func throttleFor(range: Int) -> Int
    func heatLimit() -> Int
}

// Close in and shoot a lot.
class Aggressive: Tactic {
    var preferred = 200
    func throttleFor(range: Int) -> Int { return range > preferred ? 90 : 0 }
    func heatLimit() -> Int { return 280 }
}

// Stay back and keep cool.
class Careful: Aggressive {
    override func throttleFor(range: Int) -> Int { return range < 500 ? -60 : 0 }
    override func heatLimit() -> Int { return 150 }
}

// Nothing to lose: run at them, guns blazing.
class Desperate: Aggressive {
    override func throttleFor(range: Int) -> Int { return 100 }
    override func heatLimit() -> Int { return 380 }
}

let tactics: [Tactic] = [Aggressive(), Careful(), Desperate()]
var arc = 40

while true {
    var current = 0
    if armor() < 25 {
        current = 2
    } else if armor() < 60 {
        current = 1
    }

    scanArc(arc)
    let range = scan()
    if range < 1000 {
        rotateTurret(by: scanAccuracy() * arc / 4)
        arc = max(6, arc / 2)
        turn(to: turretHeading())
        throttle(tactics[current].throttleFor(range: range))
        if heat() < tactics[current].heatLimit() {
            fire(adjust: scanAccuracy() * 2)
        }
    } else {
        arc = 40
        rotateTurret(by: 80)
    }
    if collisions() > 0 {
        resetCollisions()
        turn(by: 120)
        throttle(60)
    }
}
