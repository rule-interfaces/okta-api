import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OidcIssuer: Hashable, Sendable, JSON.Coded {
        public var url: String?

        public init(url: String? = nil) {
            self.url = url
        }
    }
}

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OidcSettings: Hashable, Sendable, JSON.Coded {
        @Named("participateSlo")
        public var participateSlo: Bool?
        @Named("sendApplicationContext")
        public var sendApplicationContext: Bool?

        public init(participateSlo: Bool? = nil, sendApplicationContext: Bool? = nil) {
            self.participateSlo = participateSlo
            self.sendApplicationContext = sendApplicationContext
        }
    }
}
