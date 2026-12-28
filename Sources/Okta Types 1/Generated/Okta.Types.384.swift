public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProfileEnrollmentPolicyRuleProfileAttribute: Hashable, Sendable, JSON.Coded {
        public var label: String?
        public var name: String?
        public var required: Bool?

        public init(label: String? = nil, name: String? = nil, required: Bool? = nil) {
            self.label = label
            self.name = name
            self.required = required
        }
    }
}
