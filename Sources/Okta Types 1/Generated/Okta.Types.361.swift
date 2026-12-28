import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DNSRecordAuthenticators: Hashable, Sendable, JSON.Coded {
        public var fqdn: String?
        @Named("recordType")
        public var recordType: String?
        @Named("verificationValue")
        public var verificationValue: String?

        public init(fqdn: String? = nil, recordType: String? = nil, verificationValue: String? = nil) {
            self.fqdn = fqdn
            self.recordType = recordType
            self.verificationValue = verificationValue
        }
    }
}
