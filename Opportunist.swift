// Hides in a corner while the others wear each other down, shooting only at robots
// that come close. Once four or fewer are left, it comes out to hunt.

config(scanner: 4, weapon: 3, armor: 2, engine: 2, heatsinks: 1)

let size = arenaSize()
let hideX = x() < size / 2 ? 50 : size - 50
let hideY = y() < size / 2 ? 50 : size - 50
var arc = 40

while true {
    let hunting = robotsAlive() <= 4
    scanArc(arc)
    let range = scan()
    let reach = hunting ? 1000 : 300

    if range < reach {
        rotateTurret(by: scanAccuracy() * arc / 4)
        arc = max(8, arc / 2)
        if heat() < 230 {
            fire(adjust: scanAccuracy() * 2)
        }
        if hunting {
            turn(to: turretHeading())
            throttle(range > 250 ? 80 : 0)
        }
    } else {
        arc = 40
        rotateTurret(by: 80)
        if !hunting {
            let dx = hideX - x()
            let dy = hideY - y()
            if dx * dx + dy * dy > 1600 {
                turn(to: angleTo(x: hideX, y: hideY))
                throttle(100)
            } else {
                throttle(0)
            }
        }
    }
    if collisions() > 0 {
        resetCollisions()
        if hunting {
            turn(by: 130)
            throttle(60)
        }
    }
}
