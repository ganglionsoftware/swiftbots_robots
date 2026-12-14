// Finds a target with a wide scan, then narrows in and follows it,
// keeping a comfortable distance and watching its heat.

config(scanner: 4, weapon: 3, armor: 2, engine: 2, heatsinks: 1)

let wide = 45
let narrow = 8
var arc = wide
var misses = 0

func steer(toward target: Int) {
    // Face the turret's direction, which is where the target is.
    turn(to: turretHeading())
    if target > 300 {
        throttle(80)
    } else if target < 120 {
        throttle(-40)
    } else {
        throttle(20)
    }
}

while true {
    scanArc(arc)
    let range = scan()
    if range < 1500 {
        misses = 0
        // Nudge the turret toward the side the target was on.
        rotateTurret(by: scanAccuracy() * arc / 4)
        arc = max(narrow, arc / 2)
        if heat() < 200 {
            fire(adjust: scanAccuracy() * 2)
        }
        steer(toward: range)
    } else {
        misses += 1
        if misses > 2 {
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