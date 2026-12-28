import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogClient: Hashable, Sendable, JSON.Coded {
        public var device: String?
        @Named("geographicalContext")
        public var geographicalContext: Okta.LogGeographicalContext?
        public var id: String?
        @Named("ipAddress")
        public var ipAddress: String?
        @Named("userAgent")
        public var userAgent: Okta.LogUserAgent?
        public var zone: String?

        public init(
            device: String? = nil,
            geographicalContext: Okta.LogGeographicalContext? = nil,
            id: String? = nil,
            ipAddress: String? = nil,
            userAgent: Okta.LogUserAgent? = nil,
            zone: String? = nil
        ) {
            self.device = device
            self.geographicalContext = geographicalContext
            self.id = id
            self.ipAddress = ipAddress
            self.userAgent = userAgent
            self.zone = zone
        }
    }
}
