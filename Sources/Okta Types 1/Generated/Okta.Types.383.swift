import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SsprSettings: Hashable, Sendable, JSON.Coded {
        @Named("allowRecoveryEmailWithoutEnrollment")
        public var allowRecoveryEmailWithoutEnrollment: Bool?

        public init(allowRecoveryEmailWithoutEnrollment: Bool? = nil) {
            self.allowRecoveryEmailWithoutEnrollment = allowRecoveryEmailWithoutEnrollment
        }
    }
}
