//
//  Outlook.swift
//  ConDaoFerryWatch
//
//  The six days from tomorrow (Vietnam dates). The keyboard HUD and the menu
//  bar panel both draw these, so they always show the same days.
//

import Foundation

struct OutlookDay: Identifiable {
    let date: Date                // midnight, Vietnam time
    let departures: [Departure]   // empty: no ferry (Monday) or beyond the forecast

    var id: Date { date }

    /// No ferry on Mondays, in either timetable.
    var isMonday: Bool { HUDCalendar.ict.component(.weekday, from: date) == 2 }

    /// Tomorrow to tomorrow + 5, as seen at `now`.
    static func next(from now: Date, departures: [Departure]) -> [OutlookDay] {
        let cal = HUDCalendar.ict
        let today = cal.startOfDay(for: now)
        return (1...6).map { offset in
            let day = cal.date(byAdding: .day, value: offset, to: today)!
            return OutlookDay(date: day, departures: departures.filter { cal.isDate($0.depart, inSameDayAs: day) })
        }
    }
}
