// Drives to the middle of the arena and holds it, turning its gun on all comers.

config(scanner: 3, weapon: 3, armor: 4, engine: 1, heatsinks: 1)

let middle = arenaSize() / 2

scanArc(15)

while true {
    let dx = middle - x()
    let dy = middle - y()
    if dx * dx + dy * dy > 1600 {
        turn(to: angleTo(x: middle, y: middle))
        throttle(100)
    } else {
        throttle(0)
    }

    if scan() < 700 {
        if heat() < 250 {
            fire(adjust: scanAccuracy() * 3)
        }
    } else {
        rotateTurret(by: 30)
    }
}
