// Crawls to the nearest corner, backs into it, and watches only the quarter of the
// arena in front of it.

config(scanner: 4, weapon: 3, armor: 3, engine: 1, heatsinks: 1)

let size = arenaSize()
let cornerX = x() < size / 2 ? 35 : size - 35
let cornerY = y() < size / 2 ? 35 : size - 35
var parked = false
var offset = -40
var step = 20

scanArc(12)

while true {
    if !parked {
        let dx = cornerX - x()
        let dy = cornerY - y()
        if dx * dx + dy * dy < 900 {
            parked = true
            throttle(0)
            // Face the middle of the arena.
            turn(to: angleTo(x: size / 2, y: size / 2))
        } else {
            turn(to: angleTo(x: cornerX, y: cornerY))
            throttle(100)
        }
    }

    if scan() < 1000 {
        if heat() < 240 {
            fire(adjust: scanAccuracy() * 2)
        }
    } else {
        // Sweep back and forth across the quarter it faces.
        offset += step
        if offset > 40 || offset < -40 {
            step = -step
        }
        aimTurret(offset)
    }
}
