// Drives flat out in a straight line and bounces off whatever it hits, like a ball.
// Its gun points straight ahead and fires at anything in the way.

config(scanner: 2, weapon: 3, armor: 3, engine: 3, heatsinks: 1)

aimTurret(0)
scanArc(20)
turn(to: random(0, 359))
throttle(100)

while true {
    if collisions() > 0 {
        resetCollisions()
        turn(by: random(110, 250))
        throttle(100)
    }
    if scan() < 500 && heat() < 280 {
        fire(adjust: scanAccuracy() * 4)
    }
}
