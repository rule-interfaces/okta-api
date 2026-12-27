public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LinksNext: Hashable, Sendable, JSON.Coded {
        public var next: Okta.HrefObjectNextLink?

        public init(next: Okta.HrefObjectNextLink? = nil) {
            self.next = next
        }
    }
}
