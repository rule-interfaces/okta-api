import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BouncesRemoveListResult: Hashable, Sendable, JSON.Coded {
        public var errors: [Okta.BouncesRemoveListError]?

        public init(errors: [Okta.BouncesRemoveListError]? = nil) {
            self.errors = errors
        }
    }
}

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThirdPartyAdminSetting: Hashable, Sendable, JSON.Coded {
        @Named("thirdPartyAdmin")
        public var thirdPartyAdmin: Bool?

        public init(thirdPartyAdmin: Bool? = nil) {
            self.thirdPartyAdmin = thirdPartyAdmin
        }
    }
}

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OktaSupportCases: Hashable, Sendable, JSON.Coded {
        @Named("supportCases")
        public var supportCases: [Okta.OktaSupportCase]?

        public init(supportCases: [Okta.OktaSupportCase]? = nil) {
            self.supportCases = supportCases
        }
    }
}
