import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssuranceMethod: Hashable, Sendable, JSON.Coded {
        public var type: Okta.AssuranceMethod.TypeValue?
        public var constraints: [Okta.AccessPolicyConstraints]?
        @Named("factorMode")
        public var factorMode: Okta.AssuranceMethod.FactorMode?
        @Named("inactivityPeriod")
        public var inactivityPeriod: String?
        @Named("reauthenticateIn")
        public var reauthenticateIn: String?

        public init(
            type: Okta.AssuranceMethod.TypeValue? = nil,
            constraints: [Okta.AccessPolicyConstraints]? = nil,
            factorMode: Okta.AssuranceMethod.FactorMode? = nil,
            inactivityPeriod: String? = nil,
            reauthenticateIn: String? = nil
        ) {
            self.type = type
            self.constraints = constraints
            self.factorMode = factorMode
            self.inactivityPeriod = inactivityPeriod
            self.reauthenticateIn = reauthenticateIn
        }
    }
}

extension Okta.AssuranceMethod.TypeValue {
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

extension Okta.AssuranceMethod.FactorMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "1FA": ._1Fa
            case "2FA": ._2Fa
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._1Fa: "1FA"
        case ._2Fa: "2FA"
        case .other(let value): value
        }
    }
}

extension Okta.AssuranceMethod {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case assurance
        case authMethodChain
        case idProofing
        case other(String)
    }
}

extension Okta.AssuranceMethod {
    public enum FactorMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _1Fa
        case _2Fa
        case other(String)
    }
}
