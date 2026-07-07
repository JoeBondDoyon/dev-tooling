import Cocoa

let stayawakePath = (NSHomeDirectory() as NSString).appendingPathComponent(".local/bin/stayawake")

final class AppDelegate: NSObject, NSApplicationDelegate {
    var statusItem: NSStatusItem!
    var timer: Timer?
    var toggleItem: NSMenuItem!
    var statusLabel: NSMenuItem!

    func applicationDidFinishLaunching(_ notification: Notification) {
        statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.squareLength)

        let menu = NSMenu()

        statusLabel = NSMenuItem(title: "Checking...", action: nil, keyEquivalent: "")
        statusLabel.isEnabled = false
        menu.addItem(statusLabel)
        menu.addItem(NSMenuItem.separator())

        toggleItem = NSMenuItem(title: "Keep Mac Awake", action: #selector(toggle), keyEquivalent: "")
        toggleItem.target = self
        menu.addItem(toggleItem)
        menu.addItem(NSMenuItem.separator())

        let quitItem = NSMenuItem(title: "Quit", action: #selector(quit), keyEquivalent: "q")
        quitItem.target = self
        menu.addItem(quitItem)

        statusItem.menu = menu

        updateState()
        timer = Timer.scheduledTimer(withTimeInterval: 5, repeats: true) { [weak self] _ in
            self?.updateState()
        }
    }

    @discardableResult
    func runStayawake(_ args: [String]) -> String {
        let task = Process()
        task.executableURL = URL(fileURLWithPath: stayawakePath)
        task.arguments = args
        let pipe = Pipe()
        task.standardOutput = pipe
        task.standardError = Pipe()
        do {
            try task.run()
            task.waitUntilExit()
        } catch {
            return ""
        }
        let data = pipe.fileHandleForReading.readDataToEndOfFile()
        return String(data: data, encoding: .utf8) ?? ""
    }

    func isRunning() -> Bool {
        return runStayawake(["status"]).contains("is running")
    }

    func updateState() {
        let on = isRunning()
        refreshIcon(isOn: on)
        toggleItem.state = on ? .on : .off
        statusLabel.title = on ? "Awake: ON" : "Awake: OFF"
    }

    func refreshIcon(isOn: Bool) {
        let symbolName = isOn ? "cup.and.saucer.fill" : "moon.zzz"
        let image = NSImage(systemSymbolName: symbolName, accessibilityDescription: "Stay Awake")
        image?.isTemplate = true
        statusItem.button?.image = image
    }

    @objc func toggle() {
        if isRunning() {
            runStayawake(["stop"])
        } else {
            runStayawake(["start"])
        }
        updateState()
    }

    @objc func quit() {
        NSApp.terminate(nil)
    }
}

let app = NSApplication.shared
let delegate = AppDelegate()
app.delegate = delegate
app.setActivationPolicy(.accessory)
app.run()
