import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BookmarkApplicationSettingsApplication: Hashable, Sendable, JSON.Coded {
        public var url: String
        @Named("requestIntegration")
        public var requestIntegration: Bool?

        public init(url: String, requestIntegration: Bool? = nil) {
            self.url = url
            self.requestIntegration = requestIntegration
        }
    }
}
