import MatrixRustSDK
import MessageFormatting
import SwiftUI

struct FormattedBodyView: View {
    @AppStorage("fontSize") private var fontSize = 13
    
    let rawBody: String
	var formattedBody: NSAttributedString? = nil
    
    init(messageContent: some MessageContent) {
        self.rawBody = messageContent.body
        
		if let formatted = messageContent.formatted, formatted.format == .html {
			self.formattedBody = MatrixClient.parseMarkdown(string: formatted.body, baseFontSize: CGFloat(fontSize))
        }
    }
    
    var body: some View {
        if let formattedBody {
            AttributedTextView(attributedString: formattedBody)
                .fixedSize(horizontal: false, vertical: true)
        } else {
            Text(rawBody)
                .textSelection(.enabled)
                .fixedSize(horizontal: false, vertical: true)
        }
    }
}
