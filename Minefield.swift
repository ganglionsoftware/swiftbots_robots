// Carries 24 mines and scatters them all over the arena, wandering between random
// points. Its gun is weak; the mines do the work.

config(scanner: 1, weapon: 1, armor: 2, engine: 3, heatsinks: 0, mines: 5)

let size = arenaSize()
var goalX = random(100, size - 100)
var goalY = random(100, size - 100)
var lastMine = 0

scanArc(45)

while true {
    let dx = goalX - x()
    let dy = goalY - y()
    if dx * dx + dy * dy < 2500 || collisions() > 0 {
        resetCollisions()
        goalX = random(100, size - 100)
        goalY = random(100, size - 100)
    }
    turn(to: angleTo(x: goalX, y: goalY))
    throttle(80)

    if mines() > 0 && time() - lastMine > 70 {
        layMine(radius: 30)
        lastMine = time()
    }
    if scan() < 300 && heat() < 250 {
        fire(adjust: scanAccuracy() * 5)
    } else {
        rotateTurret(by: 90)
    }
}
