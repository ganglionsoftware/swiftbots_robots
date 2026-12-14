// Finds a target with a wide beam, narrows the beam to a sliver, then fires one
// careful, powerful shot at a time. Never moves.

config(scanner: 5, weapon: 5, armor: 1, engine: 0, heatsinks: 1)

let widest = 32
var arc = widest

while true {
    scanArc(arc)
    let range = scan()
    if range < 1500 {
        // Centre the beam on the target before narrowing it.
        rotateTurret(by: scanAccuracy() * arc / 4)
        if arc > 2 {
            arc = arc / 2
        } else if heat() < 100 {
            fire(adjust: scanAccuracy())
        }
    } else if arc < widest {
        arc = arc * 2
    } else {
        rotateTurret(by: widest * 2)
    }
}
