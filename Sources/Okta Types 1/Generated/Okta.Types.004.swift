import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CsrMetadataSubject: Hashable, Sendable, JSON.Coded {
        @Named("commonName")
        public var commonName: String?
        @Named("countryName")
        public var countryName: String?
        @Named("localityName")
        public var localityName: String?
        @Named("organizationalUnitName")
        public var organizationalUnitName: String?
        @Named("organizationName")
        public var organizationName: String?
        @Named("stateOrProvinceName")
        public var stateOrProvinceName: String?

        public init(
            commonName: String? = nil,
            countryName: String? = nil,
            localityName: String? = nil,
            organizationalUnitName: String? = nil,
            organizationName: String? = nil,
            stateOrProvinceName: String? = nil
        ) {
            self.commonName = commonName
            self.countryName = countryName
            self.localityName = localityName
            self.organizationalUnitName = organizationalUnitName
            self.organizationName = organizationName
            self.stateOrProvinceName = stateOrProvinceName
        }
    }
}
