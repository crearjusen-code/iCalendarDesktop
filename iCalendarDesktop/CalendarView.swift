import SwiftUI

struct CalendarView: View {
    @ObservedObject var model: CalendarModel
    private let calendar = Calendar.current
    private let columns = Array(repeating: GridItem(.flexible(), spacing: 8), count: 7)

    var body: some View {
        VStack(spacing: 18) {
            HStack {
                Button("‹") { shift(-1) }.font(.system(size: 32, weight: .light))
                Spacer()
                Text(model.month, format: .dateTime.year().month(.wide))
                    .font(.system(size: 30, weight: .semibold))
                Spacer()
                Button("›") { shift(1) }.font(.system(size: 32, weight: .light))
            }
            .foregroundStyle(.primary)
            .padding(.horizontal)

            LazyVGrid(columns: columns, spacing: 8) {
                ForEach(calendar.shortWeekdaySymbols, id: \.self) { Text($0.prefix(2)).font(.caption).foregroundStyle(.secondary) }
                ForEach(days, id: \.self) { day in dayCell(day) }
            }
            .padding(.horizontal)
            Spacer()
        }
        .padding(.top, 24)
        .background(Color(.systemGray6).ignoresSafeArea())
        .onAppear { model.reload() }
        .alert("无法读取系统日历", isPresented: $model.accessDenied) { Button("确定", role: .cancel) {} }
    }

    private var days: [Date] {
        let first = calendar.date(from: calendar.dateComponents([.year, .month], from: model.month))!
        let range = calendar.range(of: .day, in: .month, for: first)!
        let offset = calendar.component(.weekday, from: first) - 1
        return Array(repeating: Date.distantPast, count: offset) + range.compactMap { calendar.date(byAdding: .day, value: $0 - 1, to: first) }
    }

    @ViewBuilder private func dayCell(_ day: Date) -> some View {
        if day == Date.distantPast { Color.clear.frame(minHeight: 110) }
        else {
            let today = calendar.isDateInToday(day)
            VStack(alignment: .leading, spacing: 4) {
                Text(day, format: .dateTime.day()).font(.headline).foregroundStyle(today ? .white : .primary)
                ForEach(model.events(on: day).prefix(3), id: \.eventIdentifier) { event in
                    Text(event.title ?? "无标题").font(.caption2).lineLimit(1).padding(3).frame(maxWidth: .infinity, alignment: .leading).background(Color(event.calendar.cgColor).opacity(0.25)).clipShape(RoundedRectangle(cornerRadius: 4))
                }
                Spacer()
            }.padding(8).frame(maxWidth: .infinity, minHeight: 110, alignment: .topLeading).background(today ? Color.accentColor : Color.white).clipShape(RoundedRectangle(cornerRadius: 12))
        }
    }

    private func shift(_ value: Int) { model.month = calendar.date(byAdding: .month, value: value, to: model.month)!; model.reload() }
}

