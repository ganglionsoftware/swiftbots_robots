// Unarmed scout. Circles with a long-range scanner and radios each target's position
// on channel 7 for Gunner robots to shoot at. Put it in a battle with Gunner.

config(scanner: 5, weapon: 0, armor: 3, engine: 3, heatsinks: 1)

var arc = 30

channel(7)
throttle(70)

// A position packed into one number, since the radio sends single numbers.
func packed(x: Int, y: Int) -> Int {
    return max(0, x) * 4096 + max(0, y)
}

while true {
    turn(by: 4)
    scanArc(arc)
    let range = scan()
    if range < 1500 {
        rotateTurret(by: scanAccuracy() * arc / 4)
        arc = max(4, arc / 2)
        if arc <= 8 {
            // Work out where the target is from my position, the beam's direction and the range.
            let radians = Double(turretHeading()) * Double.pi / 180
            let targetX = x() + Int(sin(radians) * Double(range))
            let targetY = y() - Int(cos(radians) * Double(range))
            transmit(packed(x: targetX, y: targetY))
        }
    } else {
        arc = 30
        rotateTurret(by: 60)
    }
    if collisions() > 0 {
        resetCollisions()
        turn(by: 120)
        throttle(70)
    }
}
