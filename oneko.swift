import Cocoa

// Sprites
func makeSprite(pattern: [String], colors: [Character: NSColor], scale: CGFloat = 3.5) -> NSImage {
    let height = pattern.count
    let width = pattern[0].count
    let size = NSSize(width: CGFloat(width) * scale, height: CGFloat(height) * scale)
    
    let img = NSImage(size: size)
    img.lockFocus()
    
    for y in 0..<height {
        let row = Array(pattern[height - 1 - y])
        for x in 0..<width {
            let ch = row[x]
            if let color = colors[ch] {
                color.setFill()
                NSRect(x: CGFloat(x) * scale, y: CGFloat(y) * scale, width: scale, height: scale).fill()
            }
        }
    }
    
    img.unlockFocus()
    return img
}

let C_BLACK = NSColor(calibratedRed: 0.12, green: 0.12, blue: 0.16, alpha: 1.0)
let C_WHITE = NSColor(calibratedRed: 0.98, green: 0.97, blue: 0.95, alpha: 1.0)
let C_PINK  = NSColor(calibratedRed: 0.98, green: 0.60, blue: 0.72, alpha: 1.0)
let C_EYE   = NSColor(calibratedRed: 0.20, green: 0.65, blue: 0.85, alpha: 1.0)
let C_BELL  = NSColor(calibratedRed: 0.98, green: 0.82, blue: 0.20, alpha: 1.0)

let colors: [Character: NSColor] = [
    "B": C_BLACK,
    "W": C_WHITE,
    "P": C_PINK,
    "E": C_EYE,
    "Y": C_BELL
]

// 16x16 pixel sprites
let sprSit = [
    "....BB....BB....",
    "...BPPB..BPPB...",
    "..BWWWB..BWWWB..",
    "..BWWWWBBWWWWB..",
    ".BWWWWWWWWWWWWB.",
    ".BWEBWWWWWWBEWB.",
    ".BWWWWWWWWWWWWB.",
    ".BWWWWWWWWWWWWB.",
    "..BWWWBBBWWWWB..",
    "...BWWWPWWWWB...",
    "....BWWWWWWB....",
    "...BWWWWWWWWB...",
    "..BWWWWWWWWWWB..",
    "..BWBWWWWWWWBW..",
    "..BWBWWWWWWWBW..",
    "...BB......BB..."
]

let sprRunR1 = [
    "....BB....BB....",
    "...BPPB..BPPB...",
    "..BWWWB..BWWWB..",
    ".BWWWWWWWWWWWWB.",
    ".BWWWWWWWWWEWWB.",
    ".BWWWWWWWWWWWWWB",
    "..BWWWWWWPWWWB..",
    "..BWWWWWWWWWWB..",
    "..BWWWWWWWWWWWB.",
    "..BWWWWWWWWWWWW.",
    "...BWWWWWWWWWW..",
    "....BWWWWWWWWW..",
    "...BBWBB...BWB..",
    "..BWWWWB....BB..",
    "..BB..BB........",
    "................"
]

let sprRunR2 = [
    "....BB....BB....",
    "...BPPB..BPPB...",
    "..BWWWB..BWWWB..",
    ".BWWWWWWWWWWWWB.",
    ".BWWWWWWWWWEWWB.",
    ".BWWWWWWWWWWWWWB",
    "..BWWWWWWPWWWB..",
    "..BWWWWWWWWWWB..",
    "..BWWWWWWWWWWWB.",
    "..BWWWWWWWWWWWW.",
    "...BWWWWWWWWWW..",
    "....BWWWWWWWWW..",
    "....BWB...BWWWB.",
    "....BB....BWWWB.",
    "...........BB...",
    "................"
]

let sprRunL1 = [
    "....BB....BB....",
    "...BPPB..BPPB...",
    "..BWWWB..BWWWB..",
    ".BWWWWWWWWWWWWB.",
    ".BWWEWWWWWWWWWB.",
    "BWWWWWWWWWWWWWB.",
    "..BWWWPWWWWWWB..",
    "..BWWWWWWWWWWB..",
    ".BWWWWWWWWWWWB..",
    ".WWWWWWWWWWWWB..",
    "..WWWWWWWWWWB...",
    "..WWWWWWWWWB....",
    "..BWB...BBWBB...",
    "..BB....BWWWWB..",
    "........BB..BB..",
    "................"
]

let sprRunL2 = [
    "....BB....BB....",
    "...BPPB..BPPB...",
    "..BWWWB..BWWWB..",
    ".BWWWWWWWWWWWWB.",
    ".BWWEWWWWWWWWWB.",
    "BWWWWWWWWWWWWWB.",
    "..BWWWPWWWWWWB..",
    "..BWWWWWWWWWWB..",
    ".BWWWWWWWWWWWB..",
    ".WWWWWWWWWWWWB..",
    "..WWWWWWWWWWB...",
    "..WWWWWWWWWB....",
    ".BWWWB...BWB....",
    ".BWWWB....BB....",
    "...BB...........",
    "................"
]

let sprRunU1 = [
    "....BB....BB....",
    "...BWWBB..BWWBB.",
    "..BWWWWBBWWWWWB.",
    "..BWWWWWWWWWWWB.",
    ".BWWWWWWWWWWWWB.",
    ".BWWWWWWWWWWWWB.",
    ".BWWWWWWWWWWWWB.",
    "..BWWWWWWWWWWB..",
    "..BWWWWWWWWWWB..",
    "...BWWWWWWWWB...",
    "....BWWWWWWB....",
    "....BWWWWWWB.BB.",
    "...BWWWWWWWWBWW.",
    "..BWBWWWWWWWWWB.",
    "..BB.BWWBBWWWWB.",
    "......BB...BB..."
]

let sprRunU2 = [
    "....BB....BB....",
    "...BWWBB..BWWBB.",
    "..BWWWWBBWWWWWB.",
    "..BWWWWWWWWWWWB.",
    ".BWWWWWWWWWWWWB.",
    ".BWWWWWWWWWWWWB.",
    ".BWWWWWWWWWWWWB.",
    "..BWWWWWWWWWWB..",
    "..BWWWWWWWWWWB..",
    "...BWWWWWWWWB...",
    "....BWWWWWWB....",
    ".BB.BWWWWWWB....",
    ".WWBWWWWWWWWB...",
    ".BWWWWWWWWWBW...",
    ".BWWWBBWWB.BB...",
    "...BB...BB......"
]

let sprScratch1 = [
    "....BB....BB....",
    "...BPPB..BPPB...",
    "..BWWWB..BWWWB..",
    "..BWWWWBBWWWWB..",
    ".BWWWWWWWWWWWWB.",
    ".BWEBWWWWWWBEWB.",
    ".BWWWWWWWWWWWWB.",
    ".BWWWWWWWWWWWWB.",
    "..BWWWBBBWWWWB..",
    "...BWWWPWWWWB.BB",
    "....BWWWWWWWBPPB",
    "...BWWWWWWWWWB..",
    "..BWWWWWWWWWWB..",
    "..BWBWWWWWWWBW..",
    "...BB......BB..."
]

let sprScratch2 = [
    "....BB....BB....",
    "...BPPB..BPPB...",
    "..BWWWB..BWWWB..",
    "..BWWWWBBWWWWB..",
    ".BWWWWWWWWWWWWB.",
    ".BWEBWWWWWWBEWB.",
    ".BWWWWWWWWWWWWB.",
    ".BWWWWWWWWWWWWB.",
    "..BWWWBBBWWWWB.B",
    "...BWWWPWWWWWBPP",
    "....BWWWWWWWBPPB",
    "...BWWWWWWWWWB..",
    "..BWWWWWWWWWWB..",
    "..BWBWWWWWWWBW..",
    "...BB......BB..."
]

let sprSleep1 = [
    "................",
    "................",
    "................",
    "....BB....BB....",
    "...BPPB..BPPB...",
    "..BWWWWBBWWWWB..",
    ".BWWWWWWWWWWWWB.",
    ".BWBBWWWWWWBBWB.",
    ".BWWWWWWWWWWWWB.",
    "..BWWWWWWWWWWB..",
    "...BWWWWWWWWB.z.",
    "..BWWWWWWWWWWWB.",
    ".BWWWWWWWWWWWWB.",
    "BWWWWWWWWWWWWWB.",
    ".BBBBBBBBBBBBB..",
    "................"
]

let sprSleep2 = [
    "................",
    "................",
    "................",
    "....BB....BB....",
    "...BPPB..BPPB...",
    "..BWWWWBBWWWWB..",
    ".BWWWWWWWWWWWWB.",
    ".BWBBWWWWWWBBWB.",
    ".BWWWWWWWWWWWWB.",
    "..BWWWWWWWWWWB.Z",
    "...BWWWWWWWWB.z.",
    "..BWWWWWWWWWWWB.",
    ".BWWWWWWWWWWWWB.",
    "BWWWWWWWWWWWWWB.",
    ".BBBBBBBBBBBBB..",
    "................"
]

let sprAlert = [
    ".......BB.......",
    ".......BB.......",
    ".......BB.......",
    ".......BB.......",
    "................",
    ".......BB.......",
    "....BB....BB....",
    "...BPPB..BPPB...",
    "..BWWWWBBWWWWB..",
    ".BWWWWWWWWWWWWB.",
    ".BWEBWWWWWWBEWB.",
    ".BWWWWWWWWWWWWB.",
    "..BWWWBBBWWWWB..",
    "...BWWWPWWWWB...",
    "....BWWWWWWB....",
    ".....BB..BB....."
]

// Controller
class OnekoController: NSObject, NSApplicationDelegate {
    var window: NSWindow!
    var imageView: NSImageView!
    
    var catX: CGFloat = 400
    var catY: CGFloat = 400
    var animTick: Int = 0
    var idleTicks: Int = 0
    var isSleeping: Bool = false
    
    var imgSit: NSImage!
    var imgRunR1: NSImage!, imgRunR2: NSImage!
    var imgRunL1: NSImage!, imgRunL2: NSImage!
    var imgRunU1: NSImage!, imgRunU2: NSImage!
    var imgScratch1: NSImage!, imgScratch2: NSImage!
    var imgSleep1: NSImage!, imgSleep2: NSImage!
    var imgAlert: NSImage!
    
    var timer: Timer?

    func applicationDidFinishLaunching(_ notification: Notification) {
        
        imgSit = makeSprite(pattern: sprSit, colors: colors)
        imgRunR1 = makeSprite(pattern: sprRunR1, colors: colors)
        imgRunR2 = makeSprite(pattern: sprRunR2, colors: colors)
        imgRunL1 = makeSprite(pattern: sprRunL1, colors: colors)
        imgRunL2 = makeSprite(pattern: sprRunL2, colors: colors)
        imgRunU1 = makeSprite(pattern: sprRunU1, colors: colors)
        imgRunU2 = makeSprite(pattern: sprRunU2, colors: colors)
        imgScratch1 = makeSprite(pattern: sprScratch1, colors: colors)
        imgScratch2 = makeSprite(pattern: sprScratch2, colors: colors)
        imgSleep1 = makeSprite(pattern: sprSleep1, colors: colors)
        imgSleep2 = makeSprite(pattern: sprSleep2, colors: colors)
        imgAlert = makeSprite(pattern: sprAlert, colors: colors)
        
        let size: CGFloat = 64
        window = NSWindow(
            contentRect: NSRect(x: catX, y: catY, width: size, height: size),
            styleMask: [.borderless],
            backing: .buffered,
            defer: false
        )
        window.backgroundColor = .clear
        window.isOpaque = false
        window.hasShadow = false
        window.level = .screenSaver
        window.collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary, .stationary]
        window.ignoresMouseEvents = true // click-through
        
        imageView = NSImageView(frame: NSRect(x: 0, y: 0, width: size, height: size))
        imageView.imageScaling = .scaleProportionallyUpOrDown
        imageView.image = imgSit
        window.contentView = imageView
        window.makeKeyAndOrderFront(nil)
        
        // ~8 fps tick
        timer = Timer.scheduledTimer(timeInterval: 0.12, target: self, selector: #selector(tick), userInfo: nil, repeats: true)
    }
    
    @objc func tick() {
        animTick += 1
        let mouseLoc = NSEvent.mouseLocation
        
        let targetX = mouseLoc.x - 32
        let targetY = mouseLoc.y - 16
        
        let dx = targetX - catX
        let dy = targetY - catY
        let dist = sqrt(dx * dx + dy * dy)
        
        if dist > 24 {
            
            if isSleeping {
                
                imageView.image = imgAlert
                isSleeping = false
                idleTicks = 0
                return
            }
            
            idleTicks = 0
            let speed: CGFloat = min(dist, max(8, dist * 0.15))
            let angle = atan2(dy, dx)
            catX += cos(angle) * speed
            catY += sin(angle) * speed
            
            let frameToggle = (animTick % 2 == 0)
            
            
            if abs(dx) > abs(dy) {
                if dx > 0 {
                    imageView.image = frameToggle ? imgRunR1 : imgRunR2
                } else {
                    imageView.image = frameToggle ? imgRunL1 : imgRunL2
                }
            } else {
                if dy > 0 {
                    imageView.image = frameToggle ? imgRunU1 : imgRunU2
                } else {
                    imageView.image = frameToggle ? imgRunR1 : imgRunL1
                }
            }
        } else {
            
            idleTicks += 1
            
            if idleTicks < 20 {
                
                imageView.image = imgSit
            } else if idleTicks < 60 {
                
                imageView.image = (animTick % 2 == 0) ? imgScratch1 : imgScratch2
            } else {
                
                isSleeping = true
                imageView.image = (animTick % 6 < 3) ? imgSleep1 : imgSleep2
            }
        }
        
        window.setFrameOrigin(NSPoint(x: catX, y: catY))
    }
}

let app = NSApplication.shared
app.setActivationPolicy(.accessory)
let delegate = OnekoController()
app.delegate = delegate
app.run()
