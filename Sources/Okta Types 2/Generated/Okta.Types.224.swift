import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SsprPrimaryRequirement: Hashable, Sendable, JSON.Coded {
        @Named("methodConstraints")
        public var methodConstraints: [Okta.AuthenticatorMethodConstraint]?
        public var methods: [Okta.SsprPrimaryRequirement.Methods]?

        public init(methodConstraints: [Okta.AuthenticatorMethodConstraint]? = nil, methods: [Okta.SsprPrimaryRequirement.Methods]? = nil) {
            self.methodConstraints = methodConstraints
            self.methods = methods
        }
    }
}

extension Okta.SsprPrimaryRequirement.Methods {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "push": .push
            case "sms": .sms
            case "voice": .voice
            case "email": .email
            case "otp": .otp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .push: "push"
        case .sms: "sms"
        case .voice: "voice"
        case .email: "email"
        case .otp: "otp"
        case .other(let value): value
        }
    }
}

extension Okta.SsprPrimaryRequirement {
    public enum Methods: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case push
        case sms
        case voice
        case email
        case otp
        case other(String)
    }
}
