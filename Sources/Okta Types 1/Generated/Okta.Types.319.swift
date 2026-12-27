import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogIpDetails: Hashable, Sendable, JSON.Coded {
        @Named("asNumber")
        public var asNumber: Int64?
        @Named("asOrg")
        public var asOrg: String?
        public var domain: String?
        @Named("ipServiceCategories")
        public var ipServiceCategories: [Okta.LogIpServiceCategory]?
        public var isp: String?

        public init(asNumber: Int64? = nil, asOrg: String? = nil, domain: String? = nil, ipServiceCategories: [Okta.LogIpServiceCategory]? = nil, isp: String? = nil) {
            self.asNumber = asNumber
            self.asOrg = asOrg
            self.domain = domain
            self.ipServiceCategories = ipServiceCategories
            self.isp = isp
        }
    }
}
