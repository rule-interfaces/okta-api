import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InlineHookOAuthChannelConfigCreate: Hashable, Sendable, JSON.Coded {
        @Named("authType")
        public var authType: String?

        public init(authType: String? = nil) {
            self.authType = authType
        }
    }
}
