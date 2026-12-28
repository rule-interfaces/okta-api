import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreRegistrationInlineHook: Hashable, Sendable, JSON.Coded {
        @Named("inlineHookId")
        public var inlineHookId: String?

        public init(inlineHookId: String? = nil) {
            self.inlineHookId = inlineHookId
        }
    }
}
