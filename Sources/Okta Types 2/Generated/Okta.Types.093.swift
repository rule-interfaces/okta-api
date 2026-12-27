public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProtocolIdVerification: Hashable, Sendable, JSON.Coded {
        public var credentials: Okta.IDVCredentials?
        public var endpoints: Okta.IDVEndpoints?
        public var scopes: [String]?
        public var type: String?

        public init(credentials: Okta.IDVCredentials? = nil, endpoints: Okta.IDVEndpoints? = nil, scopes: [String]? = nil, type: String? = nil) {
            self.credentials = credentials
            self.endpoints = endpoints
            self.scopes = scopes
            self.type = type
        }
    }
}
