//
//  CalendarService.swift
//  FINALex
//
//  Created by Claude on 3/9/26.
//

import Foundation
import EventKit

@Observable
class CalendarService {
    private let eventStore = EKEventStore()
    var authorizationStatus: EKAuthorizationStatus = .notDetermined

    init() {
        checkAuthorizationStatus()
    }

    func checkAuthorizationStatus() {
        authorizationStatus = EKEventStore.authorizationStatus(for: .event)
    }

    func requestAccess() async -> Bool {
        do {
            let granted = try await eventStore.requestFullAccessToEvents()
            authorizationStatus = EKEventStore.authorizationStatus(for: .event)
            return granted
        } catch {
            print("Calendar access error: \(error)")
            return false
        }
    }

    func syncTodoToCalendar(todo: Todo) async -> String? {
        if authorizationStatus != .fullAccess {
            let granted = await requestAccess()
            if !granted { return nil }
        }

        if let existingEventID = todo.calendarEventID {
            if let existingEvent = eventStore.event(withIdentifier: existingEventID) {
                updateEvent(existingEvent, with: todo)
                do {
                    try eventStore.save(existingEvent, span: .thisEvent)
                    return existingEventID
                } catch {
                    print("Failed to update event: \(error)")
                    return nil
                }
            }
        }

        let event = EKEvent(eventStore: eventStore)
        event.title = todo.title
        event.notes = todo.notes.isEmpty ? nil : todo.notes
        event.calendar = eventStore.defaultCalendarForNewEvents

        if let dueDate = todo.dueDate {
            event.startDate = dueDate
            event.endDate = dueDate.addingTimeInterval(3600)
            event.isAllDay = false
        } else {
            event.startDate = Date()
            event.endDate = Date().addingTimeInterval(3600)
            event.isAllDay = true
        }

        do {
            try eventStore.save(event, span: .thisEvent)
            return event.eventIdentifier
        } catch {
            print("Failed to save event: \(error)")
            return nil
        }
    }

    func removeTodoFromCalendar(eventID: String) async -> Bool {
        if authorizationStatus != .fullAccess { return false }

        guard let event = eventStore.event(withIdentifier: eventID) else {
            return false
        }

        do {
            try eventStore.remove(event, span: .thisEvent)
            return true
        } catch {
            print("Failed to remove event: \(error)")
            return false
        }
    }

    func fetchEventsForMonth(date: Date) -> [EKEvent] {
        if authorizationStatus != .fullAccess { return [] }

        let calendar = Calendar.current
        guard let startOfMonth = calendar.date(from: calendar.dateComponents([.year, .month], from: date)),
              let endOfMonth = calendar.date(byAdding: DateComponents(month: 1, day: -1), to: startOfMonth) else {
            return []
        }

        let predicate = eventStore.predicateForEvents(withStart: startOfMonth, end: endOfMonth, calendars: nil)
        return eventStore.events(matching: predicate)
    }

    private func updateEvent(_ event: EKEvent, with todo: Todo) {
        event.title = todo.title
        event.notes = todo.notes.isEmpty ? nil : todo.notes

        if let dueDate = todo.dueDate {
            event.startDate = dueDate
            event.endDate = dueDate.addingTimeInterval(3600)
            event.isAllDay = false
        }
    }
}
