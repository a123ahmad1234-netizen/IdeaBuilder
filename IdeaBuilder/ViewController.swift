import UIKit
import SwiftUI

class ViewController: UIViewController {
    override func viewDidLoad() {
        super.viewDidLoad()

        // Create the SwiftUI view
        let pomodoroView = PomodoroView()

        // Wrap SwiftUI inside a UIKit-compatible controller
        let hostingController = UIHostingController(rootView: pomodoroView)

        // Add it as a child view controller
        addChild(hostingController)
        hostingController.view.frame = view.bounds
        view.addSubview(hostingController.view)
        hostingController.didMove(toParent: self)
    }
}
