.pragma library

// Match the CLI's upcoming_from: prefer a running meeting, otherwise the next start.
function upcoming(day, now) {
  var datePath = now.getFullYear() + "/" + (now.getMonth() + 1) + "/" + now.getDate()
  if (!day || day.date_path !== datePath) return null

  var stamp = now.getTime() / 1000
  var live = null
  var next = null
  for (var i = 0; i < day.events.length; i++) {
    var event = day.events[i]
    if (event.start_epoch <= stamp && stamp < event.end_epoch) {
      if (!live || event.priority < live.priority
          || (event.priority === live.priority && event.start_epoch < live.start_epoch))
        live = event
    } else if (event.start_epoch > stamp) {
      if (!next || event.start_epoch < next.start_epoch
          || (event.start_epoch === next.start_epoch && event.priority < next.priority))
        next = event
    }
  }
  return live || next
}
