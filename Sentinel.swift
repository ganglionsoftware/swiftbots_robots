// Stands still and sweeps a narrow beam all the way round, firing at long range.

config(scanner: 5, weapon: 3, armor: 3, engine: 0, heatsinks: 1)

scanArc(6)

while true {
    let range = scan()
    if range < 1500 {
        if heat() < 220 {
            fire(adjust: scanAccuracy() * 2)
        }
    } else {
        rotateTurret(by: 12)
    }
}
