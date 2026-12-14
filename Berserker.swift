// Overburn always on: faster and deadlier, and always close to cooking itself.
// Charges and fires until the heat forces it to stop.

config(scanner: 2, weapon: 5, armor: 2, engine: 2, heatsinks: 1)

overburn(true)
scanArc(35)

while true {
    let range = scan()
    if range < 500 {
        rotateTurret(by: scanAccuracy() * 8)
        turn(to: turretHeading())
        throttle(100)
        if heat() < 330 {
            fire(adjust: scanAccuracy() * 3)
        }
    } else {
        rotateTurret(by: 70)
        throttle(60)
        if collisions() > 0 {
            resetCollisions()
            turn(by: 140)
        }
    }
    // Too hot to move safely: coast until it cools.
    if heat() > 360 {
        throttle(0)
    }
}
