public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrincipalRateLimitEntity: Hashable, Sendable, JSON.Coded {
        @Named("principalId")
        public var principalId: String
        @Named("principalType")
        public var principalType: Okta.PrincipalRateLimitEntity.PrincipalType
        @Named("createdBy")
        public var createdBy: String?
        @Named("createdDate")
        public var createdDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("defaultConcurrencyPercentage")
        public var defaultConcurrencyPercentage: Int64?
        @Named("defaultPercentage")
        public var defaultPercentage: Int64?
        public var id: String?
        @Named("lastUpdate")
        public var lastUpdate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("lastUpdatedBy")
        public var lastUpdatedBy: String?
        @Named("orgId")
        public var orgId: String?

        public init(
            principalId: String,
            principalType: Okta.PrincipalRateLimitEntity.PrincipalType,
            createdBy: String? = nil,
            createdDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            defaultConcurrencyPercentage: Int64? = nil,
            defaultPercentage: Int64? = nil,
            id: String? = nil,
            lastUpdate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastUpdatedBy: String? = nil,
            orgId: String? = nil
        ) {
            self.principalId = principalId
            self.principalType = principalType
            self.createdBy = createdBy
            self.createdDate = createdDate
            self.defaultConcurrencyPercentage = defaultConcurrencyPercentage
            self.defaultPercentage = defaultPercentage
            self.id = id
            self.lastUpdate = lastUpdate
            self.lastUpdatedBy = lastUpdatedBy
            self.orgId = orgId
        }
    }
}

extension Okta.PrincipalRateLimitEntity.PrincipalType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OAUTH_CLIENT": .oauthClient
            case "SSWS_TOKEN": .sswsToken
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .oauthClient: "OAUTH_CLIENT"
        case .sswsToken: "SSWS_TOKEN"
        case .other(let value): value
        }
    }
}

extension Okta.PrincipalRateLimitEntity {
    public enum PrincipalType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oauthClient
        case sswsToken
        case other(String)
    }
}
