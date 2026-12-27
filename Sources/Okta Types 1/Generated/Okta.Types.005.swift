import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CsrMetadataSubjectAltNames: Hashable, Sendable, JSON.Coded {
        @Named("dnsNames")
        public var dnsNames: [String]?

        public init(dnsNames: [String]? = nil) {
            self.dnsNames = dnsNames
        }
    }
}
