import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserFactorTokenVerifyRSA: Hashable, Sendable, JSON.Coded {
        @Named("passCode")
        public var passCode: String?

        public init(passCode: String? = nil) {
            self.passCode = passCode
        }
    }
}
