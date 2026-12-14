// No gun at all. Races at the nearest robot and blows itself up beside it.

config(scanner: 3, weapon: 0, armor: 3, engine: 5, heatsinks: 1)

scanArc(30)

while true {
    let range = scan()
    if range < 700 {
        rotateTurret(by: scanAccuracy() * 8)
        turn(to: turretHeading())
        throttle(100)
        if range < 22 {
            selfDestruct()
        }
    } else {
        rotateTurret(by: 60)
        throttle(50)
        if collisions() > 0 {
            resetCollisions()
            turn(by: 150)
        }
    }
    // Nearly dead anyway: take someone along if anyone is close.
    if armor() < 15 && radar() < 25 {
        selfDestruct()
    }
}
