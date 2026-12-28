public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationSettingsNotes: Hashable, Sendable, JSON.Coded {
        public var admin: String?
        public var enduser: String?

        public init(admin: String? = nil, enduser: String? = nil) {
            self.admin = admin
            self.enduser = enduser
        }
    }
}
