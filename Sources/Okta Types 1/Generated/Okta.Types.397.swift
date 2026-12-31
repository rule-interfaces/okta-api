public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InlineHookChannelConfigAuthSchemeResponse: Hashable, Sendable, JSON.Coded {
        public var key: String?
        public var type: String?

        public init(key: String? = nil, type: String? = nil) {
            self.key = key
            self.type = type
        }
    }
}
