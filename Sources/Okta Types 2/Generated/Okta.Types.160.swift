public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LinksNextForRoleAssignments: Hashable, Sendable, JSON.Coded {
        public var next: Okta.HrefObject?

        public init(next: Okta.HrefObject? = nil) {
            self.next = next
        }
    }
}
