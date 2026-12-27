import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogSecurityContext: Hashable, Sendable, JSON.Coded {
        @Named("asNumber")
        public var asNumber: Int64?
        @Named("asOrg")
        public var asOrg: String?
        @Named("botProtection")
        public var botProtection: Okta.LogBotProtection?
        public var domain: String?
        @Named("ipDetails")
        public var ipDetails: Okta.LogIpDetails?
        public var isp: String?
        @Named("isProxy")
        public var isProxy: Bool?
        public var risk: Okta.LogRisk?
        @Named("userBehaviors")
        public var userBehaviors: [Okta.LogUserBehavior]?

        public init(
            asNumber: Int64? = nil,
            asOrg: String? = nil,
            botProtection: Okta.LogBotProtection? = nil,
            domain: String? = nil,
            ipDetails: Okta.LogIpDetails? = nil,
            isp: String? = nil,
            isProxy: Bool? = nil,
            risk: Okta.LogRisk? = nil,
            userBehaviors: [Okta.LogUserBehavior]? = nil
        ) {
            self.asNumber = asNumber
            self.asOrg = asOrg
            self.botProtection = botProtection
            self.domain = domain
            self.ipDetails = ipDetails
            self.isp = isp
            self.isProxy = isProxy
            self.risk = risk
            self.userBehaviors = userBehaviors
        }
    }
}
