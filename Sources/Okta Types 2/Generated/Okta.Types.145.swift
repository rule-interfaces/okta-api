import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationLinks: Hashable, Sendable, JSON.Coded {
        @Named("accessPolicy")
        public var accessPolicy: Okta.AccessPolicyLink?
        public var activate: Okta.HrefObjectActivateLink?
        @Named("appLinks")
        public var appLinks: [Okta.HrefObject]?
        public var deactivate: Okta.HrefObjectDeactivateLink?
        public var groups: Okta.GroupsLink?
        public var help: Okta.HelpLink?
        public var logo: [Okta.HrefObject]?
        public var metadata: Okta.MetadataLink?
        public var `self`: Okta.HrefObjectSelfLink?
        public var users: Okta.UsersLink?

        @inline(never)
        public init(
            accessPolicy: Okta.AccessPolicyLink? = nil,
            activate: Okta.HrefObjectActivateLink? = nil,
            appLinks: [Okta.HrefObject]? = nil,
            deactivate: Okta.HrefObjectDeactivateLink? = nil,
            groups: Okta.GroupsLink? = nil,
            help: Okta.HelpLink? = nil,
            logo: [Okta.HrefObject]? = nil,
            metadata: Okta.MetadataLink? = nil,
            self _self: Okta.HrefObjectSelfLink? = nil,
            users: Okta.UsersLink? = nil
        ) {
            self.accessPolicy = accessPolicy
            self.activate = activate
            self.appLinks = appLinks
            self.deactivate = deactivate
            self.groups = groups
            self.help = help
            self.logo = logo
            self.metadata = metadata
            self.`self` = _self
            self.users = users
        }
    }
}
