// Combs the arena in lanes, up one and down the next like mowing a lawn, with its gun
// pointing ahead. Sooner or later it drives past everyone.

config(scanner: 3, weapon: 3, armor: 2, engine: 3, heatsinks: 1)

let size = arenaSize()
let lanes = size / 150
var lane = 0
var goingDown = true

aimTurret(0)
scanArc(35)

while true {
    let laneX = 75 + lane * 150
    let goalY = goingDown ? size - 60 : 60
    let dx = laneX - x()
    let dy = goalY - y()
    if dx * dx + dy * dy < 3600 {
        // End of the lane: move over one and come back the other way.
        lane = (lane + 1) % lanes
        goingDown = !goingDown
    } else {
        turn(to: angleTo(x: laneX, y: goalY))
        throttle(90)
    }
    if scan() < 600 && heat() < 250 {
        fire(adjust: scanAccuracy() * 5)
    }
}
