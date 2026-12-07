@testable import MarkdownView
import Testing

@MainActor
struct MarkdownTextViewIntrinsicWidthTests {
    private static let longText = String(
        repeating: "A long line of prose that has to wrap once it reaches the limit. ",
        count: 8
    )

    private static let table = """
    | Name | Time |
    | ---- | ---- |
    | One | 09:00 |
    | Two | 10:00 |
    """

    @Test
    func `Short text hugs its own width below the maximum`() {
        let view = MarkdownTextView()
        view.maximumWidth = 300
        view.setMarkdown("Hi")

        let size = view.intrinsicContentSize
        #expect(size.width > 0)
        #expect(size.width < 300)
        #expect(size.height > 0)
    }

    @Test
    func `Long text stops at the maximum width`() {
        let view = MarkdownTextView()
        view.maximumWidth = 300
        view.setMarkdown(Self.longText)

        let size = view.intrinsicContentSize
        #expect(size.width <= 300)
        #expect(size.width > 250)
        #expect(size.height > 0)
    }

    @Test
    func `Larger line spacing grows the measured height`() {
        func height(spacing: CGFloat) -> CGFloat {
            var theme = MarkdownTheme()
            theme.spacings.lineSpacing = spacing
            let view = MarkdownTextView()
            view.theme = theme
            view.maximumWidth = 200
            view.setMarkdown(
                "One two three four five six seven eight nine ten eleven twelve thirteen"
            )
            return view.intrinsicContentSize.height
        }

        #expect(height(spacing: 12) > height(spacing: 4))
    }

    @Test
    func `A table takes the full maximum width`() {
        let view = MarkdownTextView()
        view.maximumWidth = 300
        view.setMarkdown(Self.table)

        let size = view.intrinsicContentSize
        #expect(abs(size.width - 300) < 1)
        #expect(size.height > 0)
    }
}
