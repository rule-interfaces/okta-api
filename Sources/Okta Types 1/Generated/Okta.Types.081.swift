import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions: Hashable, Sendable, JSON.Coded {
        public var expression: Okta.Expression?
        @Named("profileSourceId")
        public var profileSourceId: String?

        public init(expression: Okta.Expression? = nil, profileSourceId: String? = nil) {
            self.expression = expression
            self.profileSourceId = profileSourceId
        }
    }
}
