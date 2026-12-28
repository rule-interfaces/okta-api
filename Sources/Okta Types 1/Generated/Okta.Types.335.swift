import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdpPolicyRuleActionMatchCriteria: Hashable, Sendable, JSON.Coded {
        @Named("propertyName")
        public var propertyName: String?
        @Named("providerExpression")
        public var providerExpression: String?

        public init(propertyName: String? = nil, providerExpression: String? = nil) {
            self.propertyName = propertyName
            self.providerExpression = providerExpression
        }
    }
}
