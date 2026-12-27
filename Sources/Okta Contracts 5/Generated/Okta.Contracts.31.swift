public import Coder
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Okta_Types
public import Okta_Types_2

extension OktaContracts5.Api.V1.Threats {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Configuration: Configuration.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Okta.Failure) -> Okta.ThreatInsightConfiguration
            func create(_ request: OktaContracts5.Api.V1.Threats.Configuration.Request.Create) async throws(Okta.Failure) -> Okta.ThreatInsightConfiguration
        }
    }
}

extension OktaContracts5.Api.V1.Threats.Configuration: HTTP.Interface {}

extension OktaContracts5.Api.V1.Threats.Configuration.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/threats/configuration"
    }
}

extension OktaContracts5.Api.V1.Threats.Configuration.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/threats/configuration"
        HTTP.Body.json(OktaContracts5.Api.V1.Threats.Configuration.Request.Create.self)
    }
}

extension OktaContracts5.Api.V1.Threats.Configuration {
    public enum Request {}
}

extension OktaContracts5.Api.V1.Threats.Configuration.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var action: OktaContracts5.Api.V1.Threats.Configuration.Request.Create.Action
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("excludeZones")
        public var excludeZones: [String]?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("_links")
        public var links: Okta.LinksSelf?

        public init(
            action: OktaContracts5.Api.V1.Threats.Configuration.Request.Create.Action,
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

extension OktaContracts5.Api.V1.Threats.Configuration.Request.Create.Action {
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

extension OktaContracts5.Api.V1.Threats.Configuration.Request.Create {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case audit
        case block
        case other(String)
    }
}
