import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DNSRecordDomains: Hashable, Sendable, JSON.Coded {
        public var expiration: String?
        public var fqdn: String?
        @Named("recordType")
        public var recordType: Okta.DNSRecordDomains.RecordType?
        public var values: [String]?

        public init(expiration: String? = nil, fqdn: String? = nil, recordType: Okta.DNSRecordDomains.RecordType? = nil, values: [String]? = nil) {
            self.expiration = expiration
            self.fqdn = fqdn
            self.recordType = recordType
            self.values = values
        }
    }
}

extension Okta.DNSRecordDomains.RecordType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CAA": .caa
            case "CNAME": .cname
            case "TXT": .txt
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .caa: "CAA"
        case .cname: "CNAME"
        case .txt: "TXT"
        case .other(let value): value
        }
    }
}

extension Okta.DNSRecordDomains {
    public enum RecordType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case caa
        case cname
        case txt
        case other(String)
    }
}
