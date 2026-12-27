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
    public struct ThreatInsightConfiguration: Hashable, Sendable, JSON.Coded {
        public var action: Okta.ThreatInsightConfiguration.Action
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("excludeZones")
        public var excludeZones: [String]?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("_links")
        public var links: Okta.LinksSelf?

        public init(
            action: Okta.ThreatInsightConfiguration.Action,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            excludeZones: [String]? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            links: Okta.LinksSelf? = nil
        ) {
            self.action = action
            self.created = created
            self.excludeZones = excludeZones
            self.lastUpdated = lastUpdated
            self.links = links
        }
    }
}

extension Okta.ThreatInsightConfiguration.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "audit": .audit
            case "block": .block
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .audit: "audit"
        case .block: "block"
        case .other(let value): value
        }
    }
}

extension Okta.ThreatInsightConfiguration {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case audit
        case block
        case other(String)
    }
}
