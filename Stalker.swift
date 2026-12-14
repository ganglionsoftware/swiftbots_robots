// Picks one robot and follows it for the rest of the battle, ignoring everyone else
// until that robot is gone.

config(scanner: 4, weapon: 3, armor: 2, engine: 2, heatsinks: 1)

var prey = -1
var lastSeen = 0
var arc = 40

while true {
    scanArc(arc)
    let range = scan()
    let seen = targetID()

    // No prey yet, or it hasn't been seen for a long while (probably destroyed): choose again.
    if range < 1000 && (prey < 0 || time() - lastSeen > 400) {
        prey = seen
    }

    if range < 1000 && seen == prey {
        lastSeen = time()
        rotateTurret(by: scanAccuracy() * arc / 4)
        arc = max(6, arc / 2)
        turn(to: turretHeading())
        throttle(range > 220 ? 85 : 10)
        if heat() < 240 {
            fire(adjust: scanAccuracy() * 2)
        }
    } else {
        // Someone else, or no one: keep looking.
        arc = 40
        rotateTurret(by: 70)
        if collisions() > 0 {
            resetCollisions()
            turn(by: 130)
            throttle(60)
        }
    }
}
