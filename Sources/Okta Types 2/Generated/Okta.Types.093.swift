public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProtocolMtls: Hashable, Sendable, JSON.Coded {
        public var credentials: Okta.MtlsCredentials?
        public var endpoints: Okta.MtlsEndpoints?
        public var type: String?

        public init(credentials: Okta.MtlsCredentials? = nil, endpoints: Okta.MtlsEndpoints? = nil, type: String? = nil) {
            self.credentials = credentials
            self.endpoints = endpoints
            self.type = type
        }
    }
}
