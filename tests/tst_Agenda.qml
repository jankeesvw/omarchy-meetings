import QtTest 1.3
import "../Agenda.js" as Agenda

TestCase {
  name: "CachedAgenda"

  function at(hour, minute) {
    return new Date(2026, 10, 30, hour, minute)
  }

  function meeting(start, end, priority) {
    return { start_epoch: start.getTime() / 1000, end_epoch: end.getTime() / 1000,
             priority: priority }
  }

  function test_tickBetweenFetches() {
    var longer = meeting(at(9, 0), at(9, 4), 3)
    var shorter = meeting(at(9, 1), at(9, 3), 1)
    var day = { date_path: "2026/11/30", events: [longer, shorter] }
    compare(Agenda.upcoming(day, at(8, 59)), longer)
    compare(Agenda.upcoming(day, at(9, 0)), longer)
    compare(Agenda.upcoming(day, at(9, 1)), shorter)
    compare(Agenda.upcoming(day, at(9, 3)), longer)
    compare(Agenda.upcoming(day, at(9, 4)), null)
    compare(Agenda.upcoming(day, new Date(2026, 10, 29, 8)), null)
    compare(Agenda.upcoming(null, at(9, 0)), null)
  }
}
