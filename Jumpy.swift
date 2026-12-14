// Sits and shoots like a turret until something hits it, then bolts in a random
// direction for a few seconds and settles somewhere new.

config(scanner: 4, weapon: 3, armor: 1, engine: 3, heatsinks: 1)

scanArc(15)
var fleeing = false

while true {
    if cyclesSinceDamage() < 15 && !fleeing {
        fleeing = true
        turn(by: random(60, 300))
        throttle(100)
    } else if fleeing && cyclesSinceDamage() > 90 {
        fleeing = false
        throttle(0)
    }
    if collisions() > 0 {
        resetCollisions()
        turn(by: 150)
    }

    if scan() < 1000 {
        if heat() < 240 {
            fire(adjust: scanAccuracy() * 3)
        }
    } else {
        rotateTurret(by: 30)
    }
}
