import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailServerListResponse: Hashable, Sendable, JSON.Coded {
        @Named("email-servers")
        public var emailServers: [Okta.BaseEmailServer]?

        public init(emailServers: [Okta.BaseEmailServer]? = nil) {
            self.emailServers = emailServers
        }
    }
}
