public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppUserCredentialsRequestPayload: Hashable, Sendable, JSON.Coded {
        public var credentials: Okta.AppUserCredentials?

        public init(credentials: Okta.AppUserCredentials? = nil) {
            self.credentials = credentials
        }
    }
}
