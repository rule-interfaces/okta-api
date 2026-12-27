import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostAuthKeepMeSignedInPrompt: Hashable, Sendable, JSON.Coded {
        @Named("acceptButtonText")
        public var acceptButtonText: String?
        @Named("rejectButtonText")
        public var rejectButtonText: String?
        public var subtitle: String?
        public var title: String?

        public init(acceptButtonText: String? = nil, rejectButtonText: String? = nil, subtitle: String? = nil, title: String? = nil) {
            self.acceptButtonText = acceptButtonText
            self.rejectButtonText = rejectButtonText
            self.subtitle = subtitle
            self.title = title
        }
    }
}
