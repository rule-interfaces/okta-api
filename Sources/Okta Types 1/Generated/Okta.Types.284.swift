import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OktaActiveDirectoryGroupProfile: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var dn: String?
        @Named("externalId")
        public var externalId: String?
        public var name: String?
        @Named("samAccountName")
        public var samAccountName: String?
        @Named("windowsDomainQualifiedName")
        public var windowsDomainQualifiedName: String?

        public init(description: String? = nil, dn: String? = nil, externalId: String? = nil, name: String? = nil, samAccountName: String? = nil, windowsDomainQualifiedName: String? = nil) {
            self.description = description
            self.dn = dn
            self.externalId = externalId
            self.name = name
            self.samAccountName = samAccountName
            self.windowsDomainQualifiedName = windowsDomainQualifiedName
        }
    }
}
