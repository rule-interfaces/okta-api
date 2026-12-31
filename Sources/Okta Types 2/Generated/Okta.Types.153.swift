public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OAuthResourceServerKeyLinks: Hashable, Sendable, JSON.Coded {
        public var activate: Okta.HrefObjectActivateLink?
        public var delete: Okta.HrefObjectDeleteLink?

        public init(activate: Okta.HrefObjectActivateLink? = nil, delete: Okta.HrefObjectDeleteLink? = nil) {
            self.activate = activate
            self.delete = delete
        }
    }
}
