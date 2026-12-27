import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PermissionConditions: Hashable, Sendable, JSON.Coded {
        public var exclude: [String: JSON]?
        public var include: [String: JSON]?

        public init(exclude: [String: JSON]? = nil, include: [String: JSON]? = nil) {
            self.exclude = exclude
            self.include = include
        }
    }
}

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroupMembershipsResponseSchema: Hashable, Sendable, JSON.Coded {
        @Named("memberExternalIds")
        public var memberExternalIds: [String]?

        public init(memberExternalIds: [String]? = nil) {
            self.memberExternalIds = memberExternalIds
        }
    }
}
