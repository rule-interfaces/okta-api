public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Okta_Types

extension OktaContracts6.Api.V1.Zones.Lifecycle {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Deactivate: Deactivate.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(zoneId: String) async throws(Okta.Failure) -> OktaContracts6.Api.V1.Zones.Lifecycle.Deactivate.Reply.CallAsFunction
        }
    }
}

extension OktaContracts6.Api.V1.Zones.Lifecycle.Deactivate: HTTP.Interface {}

extension OktaContracts6.Api.V1.Zones.Lifecycle.Deactivate.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/zones"
        \.zoneId
        "lifecycle/deactivate"
    }
}

extension OktaContracts6.Api.V1.Zones.Lifecycle.Deactivate {
    public enum Reply {}
}

extension OktaContracts6.Api.V1.Zones.Lifecycle.Deactivate.Reply {
    public enum CallAsFunction: Hashable, Sendable, JSON.Coded {
        indirect case ipNetworkZone(Okta.IPNetworkZone)
        indirect case dynamicNetworkZone(Okta.DynamicNetworkZone)
        indirect case enhancedDynamicNetworkZone(Okta.EnhancedDynamicNetworkZone)
        case other(JSON)
    }
}

extension OktaContracts6.Api.V1.Zones.Lifecycle.Deactivate.Reply.CallAsFunction {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("IP") { return .ipNetworkZone(try Okta.IPNetworkZone.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("DYNAMIC") { return .dynamicNetworkZone(try Okta.DynamicNetworkZone.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("DYNAMIC_V2") { return .enhancedDynamicNetworkZone(try Okta.EnhancedDynamicNetworkZone.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .ipNetworkZone(let value): try Okta.IPNetworkZone.coder.json(value)
                case .dynamicNetworkZone(let value): try Okta.DynamicNetworkZone.coder.json(value)
                case .enhancedDynamicNetworkZone(let value): try Okta.EnhancedDynamicNetworkZone.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
