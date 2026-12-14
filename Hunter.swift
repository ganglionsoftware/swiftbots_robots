// Hunter: finds a robot, narrows its scanner onto it, follows it and fires.
// This is the finished robot from the tutorial in Doc/tutorial.md.

config(scanner: 4, weapon: 3, armor: 2, engine: 2, heatsinks: 1)

let wide = 45
let narrow = 8
var arc = wide
var misses = 0

while true {
    scanArc(arc)
    let range = scan()
    if range < 1500 {
        misses = 0
        // Turn the turret toward the side the target was on, then tighten the beam.
        rotateTurret(by: scanAccuracy() * arc / 4)
        arc = max(narrow, arc / 2)
        if heat() < 200 {
            fire(adjust: scanAccuracy() * 2)
        }
        // Drive toward the target, but not too close.
        turn(to: turretHeading())
        if range > 300 {
            throttle(80)
        } else if range < 120 {
            throttle(-40)
        } else {
            throttle(20)
        }
    } else {
        misses += 1
        if misses > 2 {
            // Lost it: open the beam again and look somewhere else.
            arc = wide
            rotateTurret(by: arc * 2)
        }
        if collisions() > 0 {
            resetCollisions()
            turn(by: 120)
            throttle(60)
        }
    }
}
