import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CapabilitiesImportRulesObject: Hashable, Sendable, JSON.Coded {
        @Named("userCreateAndMatch")
        public var userCreateAndMatch: Okta.CapabilitiesImportRulesUserCreateAndMatchObject?

        public init(userCreateAndMatch: Okta.CapabilitiesImportRulesUserCreateAndMatchObject? = nil) {
            self.userCreateAndMatch = userCreateAndMatch
        }
    }
}
