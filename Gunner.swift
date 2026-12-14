// A big gun with almost no scanner. Listens on channel 7 for target positions sent by
// Spotter robots and fires at them from anywhere in the arena. With no Spotter in the
// battle, it falls back on its own short-range scanner.

config(scanner: 1, weapon: 5, armor: 3, engine: 0, heatsinks: 3)

channel(7)
scanArc(30)

while true {
    if dataReady() > 0 {
        // Use the newest report and drop the rest.
        var report = receive()
        while dataReady() > 0 {
            report = receive()
        }
        let targetX = report / 4096
        let targetY = report % 4096
        aimTurret(angleTo(x: targetX, y: targetY) - heading())
        if heat() < 300 {
            fire()
        }
    } else if scan() < 350 {
        if heat() < 300 {
            fire(adjust: scanAccuracy() * 4)
        }
    } else {
        rotateTurret(by: 60)
    }
}
