import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InterclientTrustMapping: Hashable, Sendable, JSON.Coded {
        @Named("appInstanceId")
        public var appInstanceId: String?
        public var created: String?
        public var id: String?
        @Named("lastUpdated")
        public var lastUpdated: String?
        @Named("lastUpdatedBy")
        public var lastUpdatedBy: String?
        @Named("orgId")
        public var orgId: String?
        @Named("trustedAppInstanceId")
        public var trustedAppInstanceId: String?

        public init(
            appInstanceId: String? = nil,
            created: String? = nil,
            id: String? = nil,
            lastUpdated: String? = nil,
            lastUpdatedBy: String? = nil,
            orgId: String? = nil,
            trustedAppInstanceId: String? = nil
        ) {
            self.appInstanceId = appInstanceId
            self.created = created
            self.id = id
            self.lastUpdated = lastUpdated
            self.lastUpdatedBy = lastUpdatedBy
            self.orgId = orgId
            self.trustedAppInstanceId = trustedAppInstanceId
        }
    }
}
