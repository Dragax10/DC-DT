import CoreMotion
import Observation

/// Inclinaison du téléphone, pour le léger reflet de la carte holographique.
/// Ne démarre pas si « Réduire les animations » est actif (la vue ne l'appelle pas).
@Observable
final class MotionTilt {
    /// Valeurs entre -1 et 1.
    private(set) var x: Double = 0
    private(set) var y: Double = 0

    @ObservationIgnored private let manager = CMMotionManager()

    func start() {
        guard manager.isDeviceMotionAvailable, !manager.isDeviceMotionActive else { return }
        manager.deviceMotionUpdateInterval = 1.0 / 30.0
        manager.startDeviceMotionUpdates(to: .main) { [weak self] motion, _ in
            guard let self, let motion else { return }
            self.x = max(-1, min(1, motion.attitude.roll / 0.6))
            self.y = max(-1, min(1, (motion.attitude.pitch - 0.6) / 0.6))
        }
    }

    func stop() {
        manager.stopDeviceMotionUpdates()
        x = 0
        y = 0
    }
}
