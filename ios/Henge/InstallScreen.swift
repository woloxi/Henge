/// Keep the first boot, recovery and the Settings picker on the same pixel grid.
struct InstallScreen {
    let fit: (width: Int, height: Int)
    let isPad: Bool

    var offersPerformance: Bool { isPad && fit.height != 1080 }

    func size(performance: Bool) -> (width: Int, height: Int) {
        guard performance && offersPerformance else { return fit }
        return (1600, Int((Double(fit.height) * 5 / 6 / 8).rounded()) * 8)
    }
}
