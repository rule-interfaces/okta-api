public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdProofingMethod: Hashable, Sendable, JSON.Coded {
        public var type: Okta.IdProofingMethod.TypeValue?
        public var id: String?

        public init(type: Okta.IdProofingMethod.TypeValue? = nil, id: String? = nil) {
            self.type = type
            self.id = id
        }
    }
}

extension Okta.IdProofingMethod.TypeValue {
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

extension Okta.IdProofingMethod {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case assurance
        case authMethodChain
        case idProofing
        case other(String)
    }
}
