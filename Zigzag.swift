// Crosses the arena in a zigzag, swerving left and right on a timer.

config(scanner: 3, weapon: 3, armor: 2, engine: 3, heatsinks: 1)

var swerve = 70
var lastSwerve = 0

scanArc(30)
turn(to: random(0, 359))
throttle(90)

while true {
    if time() - lastSwerve > 45 {
        lastSwerve = time()
        turn(by: swerve)
        swerve = -swerve
    }
    if collisions() > 0 {
        resetCollisions()
        turn(by: 160)
        throttle(90)
    }
    if scan() < 600 && heat() < 250 {
        fire(adjust: scanAccuracy() * 5)
    } else {
        rotateTurret(by: 45)
    }
}
