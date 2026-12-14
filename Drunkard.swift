// Does everything at random: speed, direction, where the gun points and whether it
// fires. Surprisingly hard to predict.

config(scanner: 3, weapon: 3, armor: 3, engine: 2, heatsinks: 1)

var lastWhim = 0

while true {
    if time() - lastWhim > 30 {
        lastWhim = time()
        turn(by: random(-90, 90))
        throttle(random(-50, 100))
        scanArc(random(5, 60))
        rotateTurret(by: random(-120, 120))
    }
    if scan() < 700 && heat() < 300 && random(1, 3) > 1 {
        fire(adjust: random(-5, 5))
    }
    if collisions() > 0 {
        resetCollisions()
        turn(by: random(90, 270))
    }
}
