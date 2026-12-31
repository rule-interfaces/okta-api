import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppleClientSigning: Hashable, Sendable, JSON.Coded {
        public var kid: String?
        @Named("privateKey")
        public var privateKey: String?
        @Named("teamId")
        public var teamId: String?

        public init(kid: String? = nil, privateKey: String? = nil, teamId: String? = nil) {
            self.kid = kid
            self.privateKey = privateKey
            self.teamId = teamId
        }
    }
}
