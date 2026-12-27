public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessPolicyConstraints: Hashable, Sendable, JSON.Coded {
        public var knowledge: Okta.KnowledgeConstraint?
        public var possession: Okta.PossessionConstraint?

        public init(knowledge: Okta.KnowledgeConstraint? = nil, possession: Okta.PossessionConstraint? = nil) {
            self.knowledge = knowledge
            self.possession = possession
        }
    }
}
