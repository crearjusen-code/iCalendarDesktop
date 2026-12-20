import SwiftUI

@main
struct iCalendarDesktopApp: App {
    @StateObject private var model = CalendarModel()

    var body: some Scene {
        WindowGroup {
            CalendarView(model: model)
                .preferredColorScheme(.light)
        }
    }
}

