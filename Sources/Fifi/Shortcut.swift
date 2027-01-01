import AppKit

/// A key combination matched by physical key (keyCode), so it works regardless of input source (e.g. Korean).
struct Shortcut: Equatable, Hashable {
    var keyCode: UInt16
    var modifiers: UInt

    static let relevantModifiers: NSEvent.ModifierFlags = [.command, .option, .control, .shift]

    init(keyCode: UInt16, modifiers: NSEvent.ModifierFlags) {
        self.keyCode = keyCode
        self.modifiers = modifiers.intersection(Self.relevantModifiers).rawValue
    }

    var modifierFlags: NSEvent.ModifierFlags { NSEvent.ModifierFlags(rawValue: modifiers) }

    static let space: UInt16 = 49
    static let leftArrow: UInt16 = 123
    static let rightArrow: UInt16 = 124
    static let upArrow: UInt16 = 126

    /// `fill-window`: ⌥⌘↑
    static let fillWindow = Shortcut(keyCode: upArrow, modifiers: [.option, .command])
    /// `fill-all`: ⌥⌘Space
    static let fillAll = Shortcut(keyCode: space, modifiers: [.option, .command])

    /// `left-half`: ⌥⌘←
    static let leftHalf = Shortcut(keyCode: leftArrow, modifiers: [.option, .command])
    /// `right-half`: ⌥⌘→
    static let rightHalf = Shortcut(keyCode: rightArrow, modifiers: [.option, .command])

}
