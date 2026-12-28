public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SsprStepUpRequirement: Hashable, Sendable, JSON.Coded {
        public var methods: [String]?
        public var required: Bool?

        public init(methods: [String]? = nil, required: Bool? = nil) {
            self.methods = methods
            self.required = required
        }
    }
}
