// Laps the arena clockwise along the walls with its turret pointing inward, so nothing
// can come at it from behind.

config(scanner: 3, weapon: 3, armor: 2, engine: 3, heatsinks: 1)

let near = 60
let far = arenaSize() - 60
let xs = [near, far, far, near]
let ys = [near, near, far, far]
var next = 0

// To the right of the body, which is the inside of a clockwise lap.
aimTurret(90)
scanArc(45)

while true {
    let dx = xs[next] - x()
    let dy = ys[next] - y()
    if dx * dx + dy * dy < 3600 {
        next = (next + 1) % 4
    } else {
        turn(to: angleTo(x: xs[next], y: ys[next]))
        throttle(90)
    }
    if scan() < 700 && heat() < 250 {
        fire(adjust: scanAccuracy() * 5)
    }
}
