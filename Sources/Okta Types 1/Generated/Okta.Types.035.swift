import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailDomainResponse: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String
        @Named("userName")
        public var userName: String
        @Named("dnsValidationRecords")
        public var dnsValidationRecords: [Okta.EmailDomainDNSRecord]?
        public var domain: String?
        public var id: String?
        @Named("validationStatus")
        public var validationStatus: Okta.EmailDomainResponse.ValidationStatus?
        @Named("validationSubdomain")
        public var validationSubdomain: String?

        public init(
            displayName: String,
            userName: String,
            dnsValidationRecords: [Okta.EmailDomainDNSRecord]? = nil,
            domain: String? = nil,
            id: String? = nil,
            validationStatus: Okta.EmailDomainResponse.ValidationStatus? = nil,
            validationSubdomain: String? = nil
        ) {
            self.displayName = displayName
            self.userName = userName
            self.dnsValidationRecords = dnsValidationRecords
            self.domain = domain
            self.id = id
            self.validationStatus = validationStatus
            self.validationSubdomain = validationSubdomain
        }
    }
}

extension Okta.EmailDomainResponse.ValidationStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DELETED": .deleted
            case "ERROR": .error
            case "NOT_STARTED": .notStarted
            case "POLLING": .polling
            case "VERIFIED": .verified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .deleted: "DELETED"
        case .error: "ERROR"
        case .notStarted: "NOT_STARTED"
        case .polling: "POLLING"
        case .verified: "VERIFIED"
        case .other(let value): value
        }
    }
}

extension Okta.EmailDomainResponse {
    public enum ValidationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deleted
        case error
        case notStarted
        case polling
        case verified
        case other(String)
    }
}
