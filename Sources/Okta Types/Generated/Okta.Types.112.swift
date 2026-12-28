public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserFactorTokenSoftwareTOTP: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("factorType")
        public var factorType: JSON?
        public var id: String?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var profile: Okta.UserFactorTokenProfile?
        public var provider: Okta.UserFactorTokenSoftwareTOTP.Provider?
        public var status: Okta.UserFactorTokenSoftwareTOTP.Status?
        @Named("vendorName")
        public var vendorName: String?
        @Named("_embedded")
        public var embedded: [String: JSON]?
        @Named("_links")
        public var links: Okta.UserFactorLinks?

        @inline(never)
        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            factorType: JSON? = nil,
            id: String? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            profile: Okta.UserFactorTokenProfile? = nil,
            provider: Okta.UserFactorTokenSoftwareTOTP.Provider? = nil,
            status: Okta.UserFactorTokenSoftwareTOTP.Status? = nil,
            vendorName: String? = nil,
            embedded: [String: JSON]? = nil,
            links: Okta.UserFactorLinks? = nil
        ) {
            self.created = created
            self.factorType = factorType
            self.id = id
            self.lastUpdated = lastUpdated
            self.profile = profile
            self.provider = provider
            self.status = status
            self.vendorName = vendorName
            self.embedded = embedded
            self.links = links
        }
    }
}

extension Okta.UserFactorTokenSoftwareTOTP.Provider {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OKTA": .okta
            case "GOOGLE": .google
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .okta: "OKTA"
        case .google: "GOOGLE"
        case .other(let value): value
        }
    }
}

extension Okta.UserFactorTokenSoftwareTOTP.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "DISABLED": .disabled
            case "ENROLLED": .enrolled
            case "EXPIRED": .expired
            case "INACTIVE": .inactive
            case "NOT_SETUP": .notSetup
            case "PENDING_ACTIVATION": .pendingActivation
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .disabled: "DISABLED"
        case .enrolled: "ENROLLED"
        case .expired: "EXPIRED"
        case .inactive: "INACTIVE"
        case .notSetup: "NOT_SETUP"
        case .pendingActivation: "PENDING_ACTIVATION"
        case .other(let value): value
        }
    }
}

extension Okta.UserFactorTokenSoftwareTOTP {
    public enum Provider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case okta
        case google
        case other(String)
    }
}

extension Okta.UserFactorTokenSoftwareTOTP {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case disabled
        case enrolled
        case expired
        case inactive
        case notSetup
        case pendingActivation
        case other(String)
    }
}
