public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct APIServiceIntegrationSecretLinks: Hashable, Sendable, JSON.Coded {
        public var activate: Okta.HrefObjectActivateLink?
        public var deactivate: Okta.HrefObjectDeactivateLink?
        public var delete: Okta.HrefObjectDeleteLink?

        public init(activate: Okta.HrefObjectActivateLink? = nil, deactivate: Okta.HrefObjectDeactivateLink? = nil, delete: Okta.HrefObjectDeleteLink? = nil) {
            self.activate = activate
            self.deactivate = deactivate
            self.delete = delete
        }
    }
}
