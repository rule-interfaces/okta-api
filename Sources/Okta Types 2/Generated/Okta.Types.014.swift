public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LinksAppAndUser: Hashable, Sendable, JSON.Coded {
        public var app: Okta.HrefObjectAppLink?
        public var group: Okta.HrefObjectGroupLink?
        public var user: Okta.HrefObjectUserLink?

        public init(app: Okta.HrefObjectAppLink? = nil, group: Okta.HrefObjectGroupLink? = nil, user: Okta.HrefObjectUserLink? = nil) {
            self.app = app
            self.group = group
            self.user = user
        }
    }
}
