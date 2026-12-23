@main
struct InstallScreenTests {
    static func main() {
        // 11-inch iPad Pro (2388 × 1668), after fitting to 1920 and rounding to 8.
        let pad = InstallScreen(fit: (1920, 1344), isPad: true)
        precondition(pad.offersPerformance)
        precondition(pad.size(performance: false) == (1920, 1344))
        precondition(pad.size(performance: true) == (1600, 1120))
        for h in stride(from: 1088, through: 1440, by: 8) {
            let size = InstallScreen(fit: (1920, h), isPad: true).size(performance: true)
            precondition(size.width == 1600 && size.height % 8 == 0)
            precondition(abs(size.height * 6 - h * 5) <= 24)
        }
        for screen in [InstallScreen(fit: (1920, 1312), isPad: false),
                       InstallScreen(fit: (1920, 1080), isPad: true)] {
            precondition(!screen.offersPerformance)
            precondition(screen.size(performance: true) == screen.fit)
        }
    }
}
