// Leaves a trail of mines with no trigger radius and sets them all off by hand when a
// robot gets close behind it.

config(scanner: 2, weapon: 1, armor: 3, engine: 3, heatsinks: 0, mines: 3)

var lastMine = 0

scanArc(40)
turn(to: random(0, 359))
throttle(75)

while true {
    if mines() > 0 && time() - lastMine > 90 {
        // Radius 0: it only goes off when detonated.
        layMine(radius: 0)
        lastMine = time()
    }
    // Far enough from the last mine to be safe, and someone is near: spring the trap.
    if radar() < 90 && time() - lastMine > 25 {
        detonateMines()
    }
    if collisions() > 0 {
        resetCollisions()
        turn(by: random(100, 170))
        throttle(75)
    }
    if scan() < 350 && heat() < 250 {
        fire(adjust: scanAccuracy() * 5)
    } else {
        rotateTurret(by: 80)
    }
}
