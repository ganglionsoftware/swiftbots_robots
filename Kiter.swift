// Keeps its distance: backs away from anything that comes close and closes in on
// anything far off, shooting the whole time.

config(scanner: 5, weapon: 2, armor: 1, engine: 3, heatsinks: 1)

let tooClose = 350
let tooFar = 650
var arc = 40

while true {
    scanArc(arc)
    let range = scan()
    if range < 1500 {
        rotateTurret(by: scanAccuracy() * arc / 4)
        arc = max(6, arc / 2)
        // Face the target either way, and pick forward or reverse.
        turn(to: turretHeading())
        if range < tooClose {
            throttle(-75)
        } else if range > tooFar {
            throttle(70)
        } else {
            throttle(0)
        }
        if heat() < 230 {
            fire(adjust: scanAccuracy() * 2)
        }
    } else {
        arc = 40
        rotateTurret(by: 80)
    }
    if collisions() > 0 {
        resetCollisions()
        // Backed into a wall: slide along it.
        turn(by: 90)
        throttle(80)
    }
}
