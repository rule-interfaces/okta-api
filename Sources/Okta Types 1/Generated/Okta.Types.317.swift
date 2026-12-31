import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogUserAgent: Hashable, Sendable, JSON.Coded {
        public var browser: String?
        public var os: String?
        @Named("rawUserAgent")
        public var rawUserAgent: String?

        public init(browser: String? = nil, os: String? = nil, rawUserAgent: String? = nil) {
            self.browser = browser
            self.os = os
            self.rawUserAgent = rawUserAgent
        }
    }
}
