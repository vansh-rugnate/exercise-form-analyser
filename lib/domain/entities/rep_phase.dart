/// Represents distinct movement phases of an exercise rep.
enum RepPhase {
  resting,    // State 0: Resting posture before movement begins
  concentric, // State 1: Active movement phase where target muscles are contracting
  peak,       // State 2: Point of maximum muscle contraction
  eccentric,  // State 3: Active movement where the muscles are returning to original posture
}