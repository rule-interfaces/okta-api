public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgOktaSupportSettingsObj: Hashable, Sendable, JSON.Coded {
        @Named("caseNumber")
        public var caseNumber: String?
        public var expiration: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var support: Okta.OrgOktaSupportSettingsObj.Support?
        @Named("_links")
        public var links: Okta.OrgOktaSupportSettingsObj.Links?

        public init(
            caseNumber: String? = nil,
            expiration: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            support: Okta.OrgOktaSupportSettingsObj.Support? = nil,
            links: Okta.OrgOktaSupportSettingsObj.Links? = nil
        ) {
            self.caseNumber = caseNumber
            self.expiration = expiration
            self.support = support
            self.links = links
        }
    }
}

extension Okta.OrgOktaSupportSettingsObj.Support {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DISABLED": .disabled
            case "ENABLED": .enabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "DISABLED"
        case .enabled: "ENABLED"
        case .other(let value): value
        }
    }
}

extension Okta.OrgOktaSupportSettingsObj {
    public enum Support: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case enabled
        case other(String)
    }
}

extension Okta.OrgOktaSupportSettingsObj {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var extend: Okta.HrefObject?
        public var revoke: Okta.HrefObject?
        public var grant: Okta.HrefObject?
        public var `case`: Okta.HrefObject?
        public var cases: Okta.HrefObject?

        public init(extend: Okta.HrefObject? = nil, revoke: Okta.HrefObject? = nil, grant: Okta.HrefObject? = nil, case: Okta.HrefObject? = nil, cases: Okta.HrefObject? = nil) {
            self.extend = extend
            self.revoke = revoke
            self.grant = grant
            self.`case` = `case`
            self.cases = cases
        }
    }
}
