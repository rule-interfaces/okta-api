import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Office365ProvisioningSettings: Hashable, Sendable, JSON.Coded {
        @Named("adminPassword")
        public var adminPassword: String
        @Named("adminUsername")
        public var adminUsername: String

        public init(adminPassword: String, adminUsername: String) {
            self.adminPassword = adminPassword
            self.adminUsername = adminUsername
        }
    }
}
