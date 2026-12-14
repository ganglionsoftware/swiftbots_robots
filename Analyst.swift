// Keeps notes. Records the range of its last few scans, works out whether the target
// is closing in or pulling away, and moves the opposite way. Prints what it concluded.

config(scanner: 5, weapon: 2, armor: 2, engine: 2, heatsinks: 1)

let none: [Int] = []
var samples = none
var arc = 30

func average(of values: [Int]) -> Int {
    var total = 0
    for value in values {
        total += value
    }
    return total / max(1, values.count)
}

while true {
    scanArc(arc)
    let range = scan()
    if range < 1500 {
        rotateTurret(by: scanAccuracy() * arc / 4)
        arc = max(6, arc / 2)
        samples.append(range)
        if heat() < 200 {
            fire(adjust: scanAccuracy() * 2)
        }
        if samples.count >= 6 {
            let closing = samples[5] < samples[0]
            turn(to: turretHeading())
            // Retreat from a target that's coming, follow one that's leaving.
            throttle(closing ? -60 : 60)
            print("\(closing ? "closing" : "leaving"), about \(average(of: samples)) m")
            samples = none
        }
    } else {
        arc = 30
        samples = none
        rotateTurret(by: 60)
    }
    if collisions() > 0 {
        resetCollisions()
        turn(by: 120)
        throttle(50)
    }
}
