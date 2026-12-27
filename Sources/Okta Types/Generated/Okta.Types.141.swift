import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OSAccountEmbedded: Hashable, Sendable, JSON.Coded {
        @Named("accountLinkedEnrollments")
        public var accountLinkedEnrollments: [Okta.AccountLinkedEnrollment]?
        public var users: [Okta.User]?

        public init(accountLinkedEnrollments: [Okta.AccountLinkedEnrollment]? = nil, users: [Okta.User]? = nil) {
            self.accountLinkedEnrollments = accountLinkedEnrollments
            self.users = users
        }
    }
}
