import SwiftUI

extension ContainerValues {
    /// A row that already draws its own face (a title, a themed button): no inner frame around it.
    @Entry var themedRowIsBare = false
}

extension View {
    func themedBareRow() -> some View { containerValue(\.themedRowIsBare, true) }

    @ViewBuilder func originalClearRow() -> some View {
        if ShellPalette.theme == .nx2apple { listRowBackground(Color.clear).listRowSeparator(.hidden) } else { self }
    }

    /// Zero or custom insets for the original look only; the themed frames set their own.
    @ViewBuilder func originalRowInsets(_ insets: EdgeInsets) -> some View {
        if ShellPalette.theme == .nx2apple { listRowInsets(insets) } else { self }
    }
}

/// A `Form` section. In the original look it is a plain `Section`. In the other themes the whole group gets one outer
/// frame, drawn piece by piece behind its rows, and every item gets its own frame inside it. Rows stay separate `Form`
/// cells, so scrolling to a row and controller focus work as before.
struct ThemedSection<Content: View, Header: View, Footer: View>: View {
    private let theme = ShellPalette.theme
    private let content: Content
    private let header: Header
    private let footer: Footer

    init(@ViewBuilder content: () -> Content, @ViewBuilder header: () -> Header, @ViewBuilder footer: () -> Footer) {
        self.content = content()
        self.header = header()
        self.footer = footer()
    }

    var body: some View {
        if theme == .nx2apple {
            Section { content } header: { header } footer: { footer }
        } else {
            Section {
                Group(subviews: content) { rows in
                    ForEach(rows) { row in
                        framed(row, first: row.id == rows.first?.id, last: row.id == rows.last?.id)
                    }
                }
            } header: {
                header.foregroundStyle(theme == .cyberpunk ? GameDetailPalette.accent : GameDetailPalette.primaryText)
            } footer: {
                footer.foregroundStyle(GameDetailPalette.secondaryText)
            }
        }
    }

    private func framed(_ row: Subview, first: Bool, last: Bool) -> some View {
        let bare = row.containerValues.themedRowIsBare
        let horizontalInset: CGFloat = theme == .cyberpunk ? 16 : 12
        return row
            .modifier(GameDetailInnerItem(enabled: !bare))
            .listRowInsets(EdgeInsets(top: first ? 12 : 4, leading: horizontalInset, bottom: last ? 12 : 4, trailing: horizontalInset))
            .listRowBackground(ThemedGroupBackground(theme: theme, first: first, last: last))
            .listRowSeparator(.hidden)
    }
}

extension ThemedSection where Header == EmptyView, Footer == EmptyView {
    init(@ViewBuilder content: () -> Content) {
        self.init(content: content, header: { EmptyView() }, footer: { EmptyView() })
    }
}

extension ThemedSection where Footer == EmptyView {
    init(@ViewBuilder content: () -> Content, @ViewBuilder header: () -> Header) {
        self.init(content: content, header: header, footer: { EmptyView() })
    }
}

extension ThemedSection where Header == EmptyView {
    init(@ViewBuilder content: () -> Content, @ViewBuilder footer: () -> Footer) {
        self.init(content: content, header: { EmptyView() }, footer: footer)
    }
}

extension View {
    /// Gives a block that draws its own contents the group's outer frame in the themed looks; unchanged in the original.
    @ViewBuilder func themedGroup() -> some View {
        if ShellPalette.theme == .nx2apple { self } else { ThemedSection { themedBareRow() } }
    }
}

/// One row's slice of its group's outer frame: the first row draws the top, the last the bottom, all draw the sides.
private struct ThemedGroupBackground: View {
    let theme: ShellTheme
    let first: Bool
    let last: Bool

    var body: some View {
        let edge = ThemedGroupShape(theme: theme, first: first, last: last, closed: false)
        ZStack {
            ThemedGroupShape(theme: theme, first: first, last: last, closed: true)
                .fill(GameDetailPalette.surface)
            if theme == .cyberpunk {
                // Keep the neon outline inside the Form row mask so the cut corners stay continuous.
                edge.strokeBorder(ShellPalette.groupFrame,
                                  style: StrokeStyle(lineWidth: 1.5, lineCap: .square, lineJoin: .miter, miterLimit: 100))
            } else {
                edge.stroke(ShellPalette.groupFrame, lineWidth: 1.5)
            }
        }
        .shadow(color: theme == .cyberpunk ? ShellPalette.cyberPurple.opacity(0.28) : .clear,
                radius: theme == .cyberpunk ? 5 : 0)
    }
}

/// Inset from the cell so the system's rounded section corners do not clip the frame.
private struct ThemedGroupShape: InsettableShape {
    typealias InsetShape = ThemedGroupShape

    let theme: ShellTheme
    let first: Bool
    let last: Bool
    /// Closed for the fill; open for the stroke, so no line crosses between two rows of one group.
    let closed: Bool
    var insetAmount: CGFloat = 0

    func inset(by amount: CGFloat) -> ThemedGroupShape {
        var shape = self
        shape.insetAmount += amount
        return shape
    }

    func path(in rect: CGRect) -> Path {
        let rect = rect.insetBy(dx: insetAmount, dy: insetAmount)
        // Form masks each row with rounded system corners. Keep the Cyberpunk miter tips clear of that mask.
        let inset: CGFloat = theme == .cyberpunk ? 7 : 4
        let left = rect.minX + inset, right = rect.maxX - inset
        let top = rect.minY + (first ? inset : 0), bottom = rect.maxY - (last ? inset : 0)

        if theme == .cyberpunk {
            // Match the setting items: only the top-left and bottom-right corners are cut.
            let cut: CGFloat = 11
            var path = Path()
            if first {
                path.move(to: CGPoint(x: left, y: bottom))
                path.addLine(to: CGPoint(x: left, y: top + cut))
                path.addLine(to: CGPoint(x: left + cut, y: top))
                path.addLine(to: CGPoint(x: right, y: top))
            } else if closed {
                path.move(to: CGPoint(x: left, y: top))
                path.addLine(to: CGPoint(x: right, y: top))
            } else {
                path.move(to: CGPoint(x: left, y: bottom))
                path.addLine(to: CGPoint(x: left, y: top))
                path.move(to: CGPoint(x: right, y: top))
            }
            path.addLine(to: CGPoint(x: right, y: last ? bottom - cut : bottom))
            if last {
                path.addLine(to: CGPoint(x: right - cut, y: bottom))
                path.addLine(to: CGPoint(x: left, y: bottom))
            } else if closed {
                path.addLine(to: CGPoint(x: left, y: bottom))
            }
            if closed || (first && last) { path.closeSubpath() }
            return path
        }

        let corner: CGFloat = 15
        var path = Path()

        func turn(_ end: CGPoint, around point: CGPoint) {
            path.addQuadCurve(to: end, control: point)
        }

        path.move(to: CGPoint(x: left, y: bottom - (last ? corner : 0)))
        path.addLine(to: CGPoint(x: left, y: top + (first ? corner : 0)))
        if first {
            turn(CGPoint(x: left + corner, y: top), around: CGPoint(x: left, y: top))
            path.addLine(to: CGPoint(x: right - corner, y: top))
            turn(CGPoint(x: right, y: top + corner), around: CGPoint(x: right, y: top))
        } else if closed {
            path.addLine(to: CGPoint(x: right, y: top))
        } else {
            path.move(to: CGPoint(x: right, y: top))
        }
        path.addLine(to: CGPoint(x: right, y: bottom - (last ? corner : 0)))
        if last {
            turn(CGPoint(x: right - corner, y: bottom), around: CGPoint(x: right, y: bottom))
            path.addLine(to: CGPoint(x: left + corner, y: bottom))
            turn(CGPoint(x: left, y: bottom - corner), around: CGPoint(x: left, y: bottom))
        }
        if closed { path.closeSubpath() }
        return path
    }
}
