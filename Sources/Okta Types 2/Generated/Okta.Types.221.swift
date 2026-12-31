import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PasswordPolicyPasswordSettingsComplexity: Hashable, Sendable, JSON.Coded {
        public var dictionary: Okta.PasswordDictionary?
        @Named("excludeAttributes")
        public var excludeAttributes: [String]?
        @Named("excludeUsername")
        public var excludeUsername: Bool?
        @Named("maxConsecutiveCharacters")
        public var maxConsecutiveCharacters: Int64?
        @Named("minLength")
        public var minLength: Int64?
        @Named("minLowerCase")
        public var minLowerCase: Int64?
        @Named("minNumber")
        public var minNumber: Int64?
        @Named("minSymbol")
        public var minSymbol: Int64?
        @Named("minUpperCase")
        public var minUpperCase: Int64?
        @Named("oelStatement")
        public var oelStatement: String?

        public init(
            dictionary: Okta.PasswordDictionary? = nil,
            excludeAttributes: [String]? = nil,
            excludeUsername: Bool? = nil,
            maxConsecutiveCharacters: Int64? = nil,
            minLength: Int64? = nil,
            minLowerCase: Int64? = nil,
            minNumber: Int64? = nil,
            minSymbol: Int64? = nil,
            minUpperCase: Int64? = nil,
            oelStatement: String? = nil
        ) {
            self.dictionary = dictionary
            self.excludeAttributes = excludeAttributes
            self.excludeUsername = excludeUsername
            self.maxConsecutiveCharacters = maxConsecutiveCharacters
            self.minLength = minLength
            self.minLowerCase = minLowerCase
            self.minNumber = minNumber
            self.minSymbol = minSymbol
            self.minUpperCase = minUpperCase
            self.oelStatement = oelStatement
        }
    }
}
