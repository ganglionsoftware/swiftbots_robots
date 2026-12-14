// All heat sinks and gun, no armor or engine. Sits still and pours out more missiles
// than anyone else can before overheating.

config(scanner: 3, weapon: 4, armor: 0, engine: 0, heatsinks: 5)

scanArc(10)

while true {
    if scan() < 700 {
        if heat() < 350 {
            fire(adjust: scanAccuracy() * 2)
        }
    } else {
        rotateTurret(by: 20)
    }
}
