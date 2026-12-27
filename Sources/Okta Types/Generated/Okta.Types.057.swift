import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProtocolSaml: Hashable, Sendable, JSON.Coded {
        public var algorithms: Okta.SamlAlgorithms?
        public var credentials: Okta.SamlCredentials?
        public var endpoints: Okta.SamlEndpoints?
        @Named("relayState")
        public var relayState: Okta.SamlRelayState?
        public var settings: Okta.SamlSettings?
        public var type: String?

        public init(
            algorithms: Okta.SamlAlgorithms? = nil,
            credentials: Okta.SamlCredentials? = nil,
            endpoints: Okta.SamlEndpoints? = nil,
            relayState: Okta.SamlRelayState? = nil,
            settings: Okta.SamlSettings? = nil,
            type: String? = nil
        ) {
            self.algorithms = algorithms
            self.credentials = credentials
            self.endpoints = endpoints
            self.relayState = relayState
            self.settings = settings
            self.type = type
        }
    }
}
