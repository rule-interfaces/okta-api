import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OktaVerifyPayload: Hashable, Sendable, JSON.Coded {
        @Named("clientVersion")
        public var clientVersion: String?

        public init(clientVersion: String? = nil) {
            self.clientVersion = clientVersion
        }
    }
}
