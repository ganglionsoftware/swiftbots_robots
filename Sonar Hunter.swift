// Has the weakest scanner there is, so it hunts by sonar: roams until it hears a robot
// within 250 m, then turns on it and attacks.

config(scanner: 0, weapon: 4, armor: 3, engine: 4, heatsinks: 1)

scanArc(45)
throttle(80)

while true {
    let bearing = sonar()
    if bearing >= 0 {
        // Sonar is only good to ±45°, so point the wide beam that way and refine by scanning.
        turn(to: bearing)
        aimTurret(0)
        let range = scan()
        if range < 250 {
            rotateTurret(by: scanAccuracy() * 10)
            if heat() < 280 {
                fire(adjust: scanAccuracy() * 5)
            }
            throttle(range < 80 ? 0 : 60)
        }
    } else {
        throttle(80)
        if collisions() > 0 {
            resetCollisions()
            turn(by: random(90, 180))
        }
    }
}
