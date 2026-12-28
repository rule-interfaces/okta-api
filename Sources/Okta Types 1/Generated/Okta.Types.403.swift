import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BySkipCountAuthenticatorGracePeriod: Hashable, Sendable, JSON.Coded {
        public var type: String?
        @Named("skipCount")
        public var skipCount: Int64?

        public init(type: String? = nil, skipCount: Int64? = nil) {
            self.type = type
            self.skipCount = skipCount
        }
    }
}
