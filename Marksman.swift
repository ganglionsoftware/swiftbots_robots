// Leads its shots: reads the target's speed and direction of travel and aims a little
// ahead of where the target is now.

config(scanner: 5, weapon: 3, armor: 2, engine: 1, heatsinks: 1)

var arc = 32

// How many degrees to aim ahead, from the sideways part of the target's motion.
func lead(heading: Int, speed: Int) -> Int {
    let sideways = sin(Double(heading) * Double.pi / 180) * Double(speed)
    return max(-5, min(5, Int(sideways / 20)))
}

throttle(30)

while true {
    scanArc(arc)
    let range = scan()
    if range < 1500 {
        rotateTurret(by: scanAccuracy() * arc / 4)
        arc = max(4, arc / 2)
        if arc <= 8 && heat() < 220 {
            fire(adjust: lead(heading: targetHeading(), speed: targetSpeed()))
        }
    } else {
        arc = 32
        rotateTurret(by: 64)
    }
    if collisions() > 0 {
        resetCollisions()
        turn(by: 110)
        throttle(30)
    }
}
