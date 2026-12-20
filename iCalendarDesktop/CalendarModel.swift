import EventKit
import SwiftUI

final class CalendarModel: ObservableObject {
    @Published var month = Date()
    @Published var events: [EKEvent] = []
    @Published var accessDenied = false
    private let store = EKEventStore()

    init() { requestAccess() }

    func requestAccess() {
        store.requestAccess(to: .event) { [weak self] granted, _ in
            DispatchQueue.main.async {
                self?.accessDenied = !granted
                if granted { self?.reload() }
            }
        }
    }

    func reload() {
        let start = Calendar.current.date(from: Calendar.current.dateComponents([.year, .month], from: month))!
        let end = Calendar.current.date(byAdding: .month, value: 1, to: start)!
        let predicate = store.predicateForEvents(withStart: start, end: end, calendars: nil)
        events = store.events(matching: predicate).sorted { $0.startDate < $1.startDate }
    }

    func events(on date: Date) -> [EKEvent] {
        events.filter { Calendar.current.isDate($0.startDate, inSameDayAs: date) }
    }
}

