// Runs sideways past its target, back and forth, with the turret locked on. Moving
// across the line of fire makes it hard to hit.

config(scanner: 4, weapon: 3, armor: 1, engine: 3, heatsinks: 1)

var arc = 40
var side = 90
var lastFlip = 0

// The turret holds its direction while the body turns under it.
keepshift(true)

while true {
    scanArc(arc)
    let range = scan()
    if range < 1000 {
        rotateTurret(by: scanAccuracy() * arc / 4)
        arc = max(8, arc / 2)
        // Body at right angles to the target.
        turn(to: (turretHeading() + side + 360) % 360)
        throttle(100)
        if heat() < 240 {
            fire(adjust: scanAccuracy() * 2)
        }
    } else {
        arc = 40
        rotateTurret(by: 80)
    }
    if time() - lastFlip > 80 || collisions() > 0 {
        resetCollisions()
        lastFlip = time()
        side = -side
    }
}
