// Never fires a shot. Runs from anything that comes near and tries to outlast everyone
// on armor alone.

config(scanner: 2, weapon: 0, armor: 5, engine: 4, heatsinks: 1)

while true {
    let threat = sonar()
    if threat >= 0 {
        // Something within 250 m: head directly away from it.
        turn(to: (threat + 180) % 360)
        throttle(100)
    } else if radar() < 450 {
        throttle(60)
    } else {
        throttle(0)
    }
    if collisions() > 0 {
        resetCollisions()
        // Cornered against a wall: break off sideways.
        turn(by: random(70, 110))
        throttle(100)
    }
}
