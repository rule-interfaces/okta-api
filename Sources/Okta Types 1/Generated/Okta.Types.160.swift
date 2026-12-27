import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailDomainDNSRecord: Hashable, Sendable, JSON.Coded {
        public var fqdn: String?
        @Named("recordType")
        public var recordType: Okta.EmailDomainDNSRecord.RecordType?
        @Named("verificationValue")
        public var verificationValue: String?

        public init(fqdn: String? = nil, recordType: Okta.EmailDomainDNSRecord.RecordType? = nil, verificationValue: String? = nil) {
            self.fqdn = fqdn
            self.recordType = recordType
            self.verificationValue = verificationValue
        }
    }
}

extension Okta.EmailDomainDNSRecord.RecordType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CNAME": .cname
            case "TXT": .txt
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cname: "CNAME"
        case .txt: "TXT"
        case .other(let value): value
        }
    }
}

extension Okta.EmailDomainDNSRecord {
    public enum RecordType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cname
        case txt
        case other(String)
    }
}
