import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroupPushMappingLinks: Hashable, Sendable, JSON.Coded {
        public var app: Okta.HrefObjectAppLink?
        @Named("sourceGroup")
        public var sourceGroup: Okta.HrefObjectGroupLink?
        @Named("targetGroup")
        public var targetGroup: Okta.HrefObjectGroupLink?

        public init(app: Okta.HrefObjectAppLink? = nil, sourceGroup: Okta.HrefObjectGroupLink? = nil, targetGroup: Okta.HrefObjectGroupLink? = nil) {
            self.app = app
            self.sourceGroup = sourceGroup
            self.targetGroup = targetGroup
        }
    }
}
