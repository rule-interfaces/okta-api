import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DomainResponse: Hashable, Sendable, JSON.Coded {
        @Named("brandId")
        public var brandId: String?
        @Named("certificateSourceType")
        public var certificateSourceType: Okta.DomainResponse.CertificateSourceType?
        @Named("dnsRecords")
        public var dnsRecords: [Okta.DNSRecordDomains]?
        public var domain: String?
        public var id: String?
        @Named("publicCertificate")
        public var publicCertificate: Okta.DomainCertificateMetadata?
        @Named("validationStatus")
        public var validationStatus: Okta.DomainResponse.ValidationStatus?
        @Named("_links")
        public var links: Okta.DomainLinks?

        public init(
            brandId: String? = nil,
            certificateSourceType: Okta.DomainResponse.CertificateSourceType? = nil,
            dnsRecords: [Okta.DNSRecordDomains]? = nil,
            domain: String? = nil,
            id: String? = nil,
            publicCertificate: Okta.DomainCertificateMetadata? = nil,
            validationStatus: Okta.DomainResponse.ValidationStatus? = nil,
            links: Okta.DomainLinks? = nil
        ) {
            self.brandId = brandId
            self.certificateSourceType = certificateSourceType
            self.dnsRecords = dnsRecords
            self.domain = domain
            self.id = id
            self.publicCertificate = publicCertificate
            self.validationStatus = validationStatus
            self.links = links
        }
    }
}

extension Okta.DomainResponse.CertificateSourceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MANUAL": .manual
            case "OKTA_MANAGED": .oktaManaged
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .manual: "MANUAL"
        case .oktaManaged: "OKTA_MANAGED"
        case .other(let value): value
        }
    }
}

extension Okta.DomainResponse.ValidationStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COMPLETED": .completed
            case "IN_PROGRESS": .inProgress
            case "NOT_STARTED": .notStarted
            case "VERIFIED": .verified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .completed: "COMPLETED"
        case .inProgress: "IN_PROGRESS"
        case .notStarted: "NOT_STARTED"
        case .verified: "VERIFIED"
        case .other(let value): value
        }
    }
}

extension Okta.DomainResponse {
    public enum CertificateSourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case manual
        case oktaManaged
        case other(String)
    }
}

extension Okta.DomainResponse {
    public enum ValidationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case inProgress
        case notStarted
        case verified
        case other(String)
    }
}
