public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Okta_Types
public import Okta_Types_2

extension OktaContracts1.Api.V1.Apps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Features: Features.Interface, Sendable {
        public protocol Interface {
            func list(appId: String) async throws(Okta.Failure) -> [OktaContracts1.Api.V1.Apps.Features.Reply.List]
            func get(appId: String, featureName: String) async throws(Okta.Failure) -> OktaContracts1.Api.V1.Apps.Features.Reply.Get
            func replace(
                appId: String,
                featureName: String,
                _ request: OktaContracts1.Api.V1.Apps.Features.Request.ReplaceBody
            ) async throws(Okta.Failure) -> OktaContracts1.Api.V1.Apps.Features.Reply.Replace
        }
    }
}

extension OktaContracts1.Api.V1.Apps.Features: HTTP.Interface {}

extension OktaContracts1.Api.V1.Apps.Features.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/apps"
        \.appId
        "features"
    }
}

extension OktaContracts1.Api.V1.Apps.Features.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/apps"
        \.appId
        "features"
        \.featureName
    }
}

extension OktaContracts1.Api.V1.Apps.Features.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/apps"
        \.appId
        "features"
        \.featureName
        HTTP.Body.json(OktaContracts1.Api.V1.Apps.Features.Request.ReplaceBody.self)
    }
}

extension OktaContracts1.Api.V1.Apps.Features {
    public enum Request {}
}

extension OktaContracts1.Api.V1.Apps.Features.Request {
    public enum ReplaceBody: Hashable, Sendable, JSON.Coded {
        indirect case capabilitiesObject(Okta.CapabilitiesObject)
        indirect case capabilitiesInboundProvisioningObject(Okta.CapabilitiesInboundProvisioningObject)
        case other(JSON)
    }
}

extension OktaContracts1.Api.V1.Apps.Features {
    public enum Reply {}
}

extension OktaContracts1.Api.V1.Apps.Features.Reply {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case userProvisioningApplicationFeature(Okta.UserProvisioningApplicationFeature)
        indirect case inboundProvisioningApplicationFeature(Okta.InboundProvisioningApplicationFeature)
        case other(JSON)
    }
}

extension OktaContracts1.Api.V1.Apps.Features.Reply {
    public enum Get: Hashable, Sendable, JSON.Coded {
        indirect case userProvisioningApplicationFeature(Okta.UserProvisioningApplicationFeature)
        indirect case inboundProvisioningApplicationFeature(Okta.InboundProvisioningApplicationFeature)
        case other(JSON)
    }
}

extension OktaContracts1.Api.V1.Apps.Features.Reply {
    public enum Replace: Hashable, Sendable, JSON.Coded {
        indirect case userProvisioningApplicationFeature(Okta.UserProvisioningApplicationFeature)
        indirect case inboundProvisioningApplicationFeature(Okta.InboundProvisioningApplicationFeature)
        case other(JSON)
    }
}

extension OktaContracts1.Api.V1.Apps.Features.Reply.List {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["name"] == .string("USER_PROVISIONING") { return .userProvisioningApplicationFeature(try Okta.UserProvisioningApplicationFeature.coder.parse(json: json)) }
                if json.isObject && json["name"] == .string("INBOUND_PROVISIONING") {
                    return .inboundProvisioningApplicationFeature(try Okta.InboundProvisioningApplicationFeature.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .userProvisioningApplicationFeature(let value): try Okta.UserProvisioningApplicationFeature.coder.json(value)
                case .inboundProvisioningApplicationFeature(let value): try Okta.InboundProvisioningApplicationFeature.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OktaContracts1.Api.V1.Apps.Features.Reply.Get {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["name"] == .string("USER_PROVISIONING") { return .userProvisioningApplicationFeature(try Okta.UserProvisioningApplicationFeature.coder.parse(json: json)) }
                if json.isObject && json["name"] == .string("INBOUND_PROVISIONING") {
                    return .inboundProvisioningApplicationFeature(try Okta.InboundProvisioningApplicationFeature.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .userProvisioningApplicationFeature(let value): try Okta.UserProvisioningApplicationFeature.coder.json(value)
                case .inboundProvisioningApplicationFeature(let value): try Okta.InboundProvisioningApplicationFeature.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OktaContracts1.Api.V1.Apps.Features.Request.ReplaceBody {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Okta.has(json, ["importSettings", "importRules"]) {
                    return .capabilitiesInboundProvisioningObject(try Okta.CapabilitiesInboundProvisioningObject.coder.parse(json: json))
                }
                if json.isObject { return .capabilitiesObject(try Okta.CapabilitiesObject.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .capabilitiesObject(let value): try Okta.CapabilitiesObject.coder.json(value)
                case .capabilitiesInboundProvisioningObject(let value): try Okta.CapabilitiesInboundProvisioningObject.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OktaContracts1.Api.V1.Apps.Features.Reply.Replace {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["name"] == .string("USER_PROVISIONING") { return .userProvisioningApplicationFeature(try Okta.UserProvisioningApplicationFeature.coder.parse(json: json)) }
                if json.isObject && json["name"] == .string("INBOUND_PROVISIONING") {
                    return .inboundProvisioningApplicationFeature(try Okta.InboundProvisioningApplicationFeature.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .userProvisioningApplicationFeature(let value): try Okta.UserProvisioningApplicationFeature.coder.json(value)
                case .inboundProvisioningApplicationFeature(let value): try Okta.InboundProvisioningApplicationFeature.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
