public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LinksAssignee: Hashable, Sendable, JSON.Coded {
        public var assignee: Okta.HrefObjectAssigneeLink?

        public init(assignee: Okta.HrefObjectAssigneeLink? = nil) {
            self.assignee = assignee
        }
    }
}
