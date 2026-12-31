import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticationMethodChainMethod: Hashable, Sendable, JSON.Coded {
        public var type: Okta.AuthenticationMethodChainMethod.TypeValue?
        public var chains: [Okta.AuthenticationMethodChain]?
        @Named("reauthenticateIn")
        public var reauthenticateIn: String?

        public init(type: Okta.AuthenticationMethodChainMethod.TypeValue? = nil, chains: [Okta.AuthenticationMethodChain]? = nil, reauthenticateIn: String? = nil) {
            self.type = type
            self.chains = chains
            self.reauthenticateIn = reauthenticateIn
        }
    }
}

extension Okta.AuthenticationMethodChainMethod.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ASSURANCE": .assurance
            case "AUTH_METHOD_CHAIN": .authMethodChain
            case "ID_PROOFING": .idProofing
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .assurance: "ASSURANCE"
        case .authMethodChain: "AUTH_METHOD_CHAIN"
        case .idProofing: "ID_PROOFING"
        case .other(let value): value
        }
    }
}

extension Okta.AuthenticationMethodChainMethod {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case assurance
        case authMethodChain
        case idProofing
        case other(String)
    }
}
