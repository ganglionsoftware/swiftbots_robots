// Patient and cool: fires only when its heat is almost gone, so it never slows down
// or burns. Plods around behind heavy armor.

config(scanner: 4, weapon: 2, armor: 4, engine: 1, heatsinks: 1)

var arc = 30

throttle(40)

while true {
    scanArc(arc)
    let range = scan()
    if range < 1000 {
        rotateTurret(by: scanAccuracy() * arc / 4)
        arc = max(4, arc / 2)
        if heat() < 40 {
            fire(adjust: scanAccuracy())
        }
    } else {
        arc = 30
        rotateTurret(by: 60)
    }
    if collisions() > 0 {
        resetCollisions()
        turn(by: 100)
        throttle(40)
    }
}
