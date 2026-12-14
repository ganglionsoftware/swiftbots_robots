// Heavy armor, big gun, short sight. Charges whatever it sees and fires at point-blank
// range, where it rarely misses.

config(scanner: 1, weapon: 4, armor: 4, engine: 2, heatsinks: 1)

scanArc(40)
var lost = 0

while true {
    let range = scan()
    if range < 350 {
        lost = 0
        rotateTurret(by: scanAccuracy() * 10)
        turn(to: turretHeading())
        throttle(100)
        if range < 160 && heat() < 300 {
            fire(adjust: scanAccuracy() * 3)
        }
    } else {
        lost += 1
        rotateTurret(by: 80)
        // Nothing nearby: roam to find a fight.
        if lost > 6 {
            throttle(70)
        }
        if collisions() > 0 {
            resetCollisions()
            turn(by: 135)
        }
    }
}
