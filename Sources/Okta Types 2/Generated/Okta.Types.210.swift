import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogIpAddress: Hashable, Sendable, JSON.Coded {
        @Named("geographicalContext")
        public var geographicalContext: Okta.LogGeographicalContext?
        public var ip: String?
        @Named("ipDetails")
        public var ipDetails: Okta.LogIpDetails?
        public var source: String?
        public var version: String?

        public init(geographicalContext: Okta.LogGeographicalContext? = nil, ip: String? = nil, ipDetails: Okta.LogIpDetails? = nil, source: String? = nil, version: String? = nil) {
            self.geographicalContext = geographicalContext
            self.ip = ip
            self.ipDetails = ipDetails
            self.source = source
            self.version = version
        }
    }
}
