// Raises its shield while under fire and lowers it to cool off. The shield turns part
// of each hit into heat, so it holds fire while shielded and hot.

config(scanner: 3, weapon: 2, armor: 2, engine: 1, heatsinks: 1, shield: 3)

scanArc(20)
throttle(30)

while true {
    let underFire = cyclesSinceDamage() < 40
    shield(underFire && heat() < 280)

    if scan() < 700 {
        if heat() < 200 {
            fire(adjust: scanAccuracy() * 4)
        }
    } else {
        rotateTurret(by: 40)
    }
    if collisions() > 0 {
        resetCollisions()
        turn(by: 120)
        throttle(30)
    }
}
