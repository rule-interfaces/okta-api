import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct APNSConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("fileName")
        public var fileName: String?
        @Named("keyId")
        public var keyId: String?
        @Named("teamId")
        public var teamId: String?
        @Named("tokenSigningKey")
        public var tokenSigningKey: String?

        public init(fileName: String? = nil, keyId: String? = nil, teamId: String? = nil, tokenSigningKey: String? = nil) {
            self.fileName = fileName
            self.keyId = keyId
            self.teamId = teamId
            self.tokenSigningKey = tokenSigningKey
        }
    }
}
