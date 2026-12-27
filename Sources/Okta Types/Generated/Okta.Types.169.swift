public import JSON
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    public enum VerificationMethod: Hashable, Sendable, JSON.Coded {
        indirect case assuranceMethod(Okta.AssuranceMethod)
        indirect case authenticationMethodChainMethod(Okta.AuthenticationMethodChainMethod)
        indirect case idProofingMethod(Okta.IdProofingMethod)
        case other(JSON)
    }
}

extension Okta.VerificationMethod {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("ASSURANCE") { return .assuranceMethod(try Okta.AssuranceMethod.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("AUTH_METHOD_CHAIN") { return .authenticationMethodChainMethod(try Okta.AuthenticationMethodChainMethod.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ID_PROOFING") { return .idProofingMethod(try Okta.IdProofingMethod.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .assuranceMethod(let value): try Okta.AssuranceMethod.coder.json(value)
                case .authenticationMethodChainMethod(let value): try Okta.AuthenticationMethodChainMethod.coder.json(value)
                case .idProofingMethod(let value): try Okta.IdProofingMethod.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
