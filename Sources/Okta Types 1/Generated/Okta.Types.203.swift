import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BouncesRemoveListError: Hashable, Sendable, JSON.Coded {
        @Named("emailAddress")
        public var emailAddress: String?
        public var reason: String?

        public init(emailAddress: String? = nil, reason: String? = nil) {
            self.emailAddress = emailAddress
            self.reason = reason
        }
    }
}
