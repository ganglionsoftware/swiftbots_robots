// Drives in a steady circle, which makes it hard to hit, and fires outward as it goes.

config(scanner: 3, weapon: 2, armor: 2, engine: 4, heatsinks: 1)

scanArc(25)
throttle(80)

while true {
    turn(by: 6)
    if scan() < 700 {
        if heat() < 250 {
            fire(adjust: scanAccuracy() * 4)
        }
    } else {
        rotateTurret(by: 50)
    }
    if collisions() > 0 {
        resetCollisions()
        // Break out of the circle to get off the wall.
        turn(by: 120)
        throttle(80)
    }
}
