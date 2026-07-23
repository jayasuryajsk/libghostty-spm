//
//  TerminalInteractionDelegate.swift
//  libghostty-spm
//
//  Host hook for discrete terminal clicks. Lets an embedding app claim a
//  single left-click on a specific grid cell (e.g. click-to-place-cursor,
//  clickable cells) WITHOUT disturbing normal selection, drag, right-click,
//  or TUI mouse reporting. See claim-with-cancel semantics on
//  `AppTerminalView` mouse handling.
//

#if canImport(AppKit) && !canImport(UIKit)
    import AppKit

    /// A resolved grid cell under a click.
    public struct TerminalCellHit: Sendable, Equatable {
        /// 0-based viewport row (top = 0).
        public let row: Int
        /// 0-based column (left = 0).
        public let col: Int
        /// Click location in top-left-origin view points (for overlays).
        public let pixel: CGPoint

        public init(row: Int, col: Int, pixel: CGPoint) {
            self.row = row
            self.col = col
            self.pixel = pixel
        }
    }

    @MainActor
    public protocol TerminalInteractionDelegate: AnyObject {
        /// Called on a single left `mouseDown`, before the view forwards the
        /// press to the terminal core. Return `true` to CONSUME the click
        /// (the core press/selection is withheld); return `false` to pass
        /// through unchanged.
        ///
        /// Never called for drags (a claimed click that then moves past the
        /// drag threshold is cancelled and replayed to the core as a normal
        /// selection), right-clicks, or double/triple-clicks. The invariant:
        /// normal terminal interaction is unchanged unless the app
        /// explicitly consumes a discrete click.
        func terminalView(_ view: AppTerminalView,
                          didClick hit: TerminalCellHit,
                          event: NSEvent) -> Bool
    }
#endif
