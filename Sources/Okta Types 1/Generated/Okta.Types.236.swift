import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserFactorTokenVerifySymantec: Hashable, Sendable, JSON.Coded {
        @Named("nextPassCode")
        public var nextPassCode: Int64?
        @Named("passCode")
        public var passCode: String?

        public init(nextPassCode: Int64? = nil, passCode: String? = nil) {
            self.nextPassCode = nextPassCode
            self.passCode = passCode
        }
    }
}
