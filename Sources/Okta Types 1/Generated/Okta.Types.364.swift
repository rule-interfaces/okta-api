import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountLinkedEnrollmentProfile: Hashable, Sendable, JSON.Coded {
        @Named("authenticationMethod")
        public var authenticationMethod: Okta.AccountLinkedEnrollmentProfile.AuthenticationMethod?

        public init(authenticationMethod: Okta.AccountLinkedEnrollmentProfile.AuthenticationMethod? = nil) {
            self.authenticationMethod = authenticationMethod
        }
    }
}

extension Okta.AccountLinkedEnrollmentProfile.AuthenticationMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PASSWORD": .password
            case "SECURE_ENCLAVE": .secureEnclave
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .password: "PASSWORD"
        case .secureEnclave: "SECURE_ENCLAVE"
        case .other(let value): value
        }
    }
}

extension Okta.AccountLinkedEnrollmentProfile {
    public enum AuthenticationMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case password
        case secureEnclave
        case other(String)
    }
}
