import Testing
@testable import FilmStrip

/// Which of macOS's two free-space figures the check before a file is written
/// goes by.
@Suite("Free space")
struct FreeSpaceTests {

    @Test("The important-usage figure wins, since it counts purgeable space")
    func prefersImportantUsage() {
        #expect(AudioExtractor.freeBytes(importantUsage: 500, plain: 300) == 500)
    }

    /// Volumes other than the startup disk can report 0 there with plenty free,
    /// which failed every extraction to one with "Zero KB available".
    @Test("A zero or missing figure falls back to the plain one")
    func fallsBack() {
        #expect(AudioExtractor.freeBytes(importantUsage: 0, plain: 300) == 300)
        #expect(AudioExtractor.freeBytes(importantUsage: nil, plain: 300) == 300)
    }

    @Test("A full volume still reads as full")
    func full() {
        #expect(AudioExtractor.freeBytes(importantUsage: 0, plain: 0) == 0)
        #expect(AudioExtractor.freeBytes(importantUsage: 0, plain: nil) == 0)
    }

    @Test("No figure at all is unknown, not full")
    func unknown() {
        #expect(AudioExtractor.freeBytes(importantUsage: nil, plain: nil) == nil)
    }
}
