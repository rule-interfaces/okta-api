import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebAuthnRpIdDomain: Hashable, Sendable, JSON.Coded {
        @Named("dnsRecord")
        public var dnsRecord: Okta.DNSRecordAuthenticators?
        public var name: String?
        @Named("validationStatus")
        public var validationStatus: Okta.WebAuthnRpIdDomain.ValidationStatus?

        public init(dnsRecord: Okta.DNSRecordAuthenticators? = nil, name: String? = nil, validationStatus: Okta.WebAuthnRpIdDomain.ValidationStatus? = nil) {
            self.dnsRecord = dnsRecord
            self.name = name
            self.validationStatus = validationStatus
        }
    }
}

extension Okta.WebAuthnRpIdDomain.ValidationStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NOT_STARTED": .notStarted
            case "IN_PROGRESS": .inProgress
            case "VERIFIED": .verified
            case "ERROR": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notStarted: "NOT_STARTED"
        case .inProgress: "IN_PROGRESS"
        case .verified: "VERIFIED"
        case .error: "ERROR"
        case .other(let value): value
        }
    }
}

extension Okta.WebAuthnRpIdDomain {
    public enum ValidationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notStarted
        case inProgress
        case verified
        case error
        case other(String)
    }
}
