public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PasswordDictionary: Hashable, Sendable, JSON.Coded {
        public var common: Okta.PasswordDictionaryCommon?

        public init(common: Okta.PasswordDictionaryCommon? = nil) {
            self.common = common
        }
    }
}
