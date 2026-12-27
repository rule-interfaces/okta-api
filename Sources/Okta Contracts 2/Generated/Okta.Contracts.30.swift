public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Okta_Types
public import Okta_Types_2

extension OktaContracts2.Api.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Behaviors: Behaviors.Interface, Sendable {
        public protocol Interface {
            var lifecycle: OktaContracts2.Api.V1.Behaviors.Lifecycle { get }
            func list() async throws(Okta.Failure) -> [OktaContracts2.Api.V1.Behaviors.Reply.List]
            func create(_ request: OktaContracts2.Api.V1.Behaviors.Request.CreateBody) async throws(Okta.Failure) -> OktaContracts2.Api.V1.Behaviors.Reply.Create
            func get(behaviorId: String) async throws(Okta.Failure) -> OktaContracts2.Api.V1.Behaviors.Reply.Get
            func replace(behaviorId: String, _ request: OktaContracts2.Api.V1.Behaviors.Request.ReplaceBody) async throws(Okta.Failure) -> OktaContracts2.Api.V1.Behaviors.Reply.Replace
            func delete(behaviorId: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts2.Api.V1.Behaviors: HTTP.Interface {}

extension OktaContracts2.Api.V1.Behaviors.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/behaviors"
    }
}

extension OktaContracts2.Api.V1.Behaviors.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/behaviors"
        HTTP.Body.json(OktaContracts2.Api.V1.Behaviors.Request.CreateBody.self)
    }
}

extension OktaContracts2.Api.V1.Behaviors.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/behaviors"
        \.behaviorId
    }
}

extension OktaContracts2.Api.V1.Behaviors.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/behaviors"
        \.behaviorId
        HTTP.Body.json(OktaContracts2.Api.V1.Behaviors.Request.ReplaceBody.self)
    }
}

extension OktaContracts2.Api.V1.Behaviors.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/behaviors"
        \.behaviorId
    }
}

extension OktaContracts2.Api.V1.Behaviors {
    public enum Request {}
}

extension OktaContracts2.Api.V1.Behaviors.Request {
    public enum CreateBody: Hashable, Sendable, JSON.Coded {
        indirect case behaviorRuleAnomalousLocation(Okta.BehaviorRuleAnomalousLocation)
        indirect case behaviorRuleAnomalousIp(Okta.BehaviorRuleAnomalousIP)
        indirect case behaviorRuleAnomalousDevice(Okta.BehaviorRuleAnomalousDevice)
        indirect case behaviorRuleVelocity(Okta.BehaviorRuleVelocity)
        indirect case behaviorRuleAsn(Okta.BehaviorRuleASN)
        case other(JSON)
    }
}

extension OktaContracts2.Api.V1.Behaviors.Request {
    public enum ReplaceBody: Hashable, Sendable, JSON.Coded {
        indirect case behaviorRuleAnomalousLocation(Okta.BehaviorRuleAnomalousLocation)
        indirect case behaviorRuleAnomalousIp(Okta.BehaviorRuleAnomalousIP)
        indirect case behaviorRuleAnomalousDevice(Okta.BehaviorRuleAnomalousDevice)
        indirect case behaviorRuleVelocity(Okta.BehaviorRuleVelocity)
        indirect case behaviorRuleAsn(Okta.BehaviorRuleASN)
        case other(JSON)
    }
}

extension OktaContracts2.Api.V1.Behaviors {
    public enum Reply {}
}

extension OktaContracts2.Api.V1.Behaviors.Reply {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case behaviorRuleAnomalousLocation(Okta.BehaviorRuleAnomalousLocation)
        indirect case behaviorRuleAnomalousIp(Okta.BehaviorRuleAnomalousIP)
        indirect case behaviorRuleAnomalousDevice(Okta.BehaviorRuleAnomalousDevice)
        indirect case behaviorRuleVelocity(Okta.BehaviorRuleVelocity)
        indirect case behaviorRuleAsn(Okta.BehaviorRuleASN)
        case other(JSON)
    }
}

extension OktaContracts2.Api.V1.Behaviors.Reply {
    public enum Create: Hashable, Sendable, JSON.Coded {
        indirect case behaviorRuleAnomalousLocation(Okta.BehaviorRuleAnomalousLocation)
        indirect case behaviorRuleAnomalousIp(Okta.BehaviorRuleAnomalousIP)
        indirect case behaviorRuleAnomalousDevice(Okta.BehaviorRuleAnomalousDevice)
        indirect case behaviorRuleVelocity(Okta.BehaviorRuleVelocity)
        indirect case behaviorRuleAsn(Okta.BehaviorRuleASN)
        case other(JSON)
    }
}

extension OktaContracts2.Api.V1.Behaviors.Reply {
    public enum Get: Hashable, Sendable, JSON.Coded {
        indirect case behaviorRuleAnomalousLocation(Okta.BehaviorRuleAnomalousLocation)
        indirect case behaviorRuleAnomalousIp(Okta.BehaviorRuleAnomalousIP)
        indirect case behaviorRuleAnomalousDevice(Okta.BehaviorRuleAnomalousDevice)
        indirect case behaviorRuleVelocity(Okta.BehaviorRuleVelocity)
        indirect case behaviorRuleAsn(Okta.BehaviorRuleASN)
        case other(JSON)
    }
}

extension OktaContracts2.Api.V1.Behaviors.Reply {
    public enum Replace: Hashable, Sendable, JSON.Coded {
        indirect case behaviorRuleAnomalousLocation(Okta.BehaviorRuleAnomalousLocation)
        indirect case behaviorRuleAnomalousIp(Okta.BehaviorRuleAnomalousIP)
        indirect case behaviorRuleAnomalousDevice(Okta.BehaviorRuleAnomalousDevice)
        indirect case behaviorRuleVelocity(Okta.BehaviorRuleVelocity)
        indirect case behaviorRuleAsn(Okta.BehaviorRuleASN)
        case other(JSON)
    }
}

extension OktaContracts2.Api.V1.Behaviors.Reply.List {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("ANOMALOUS_LOCATION") { return .behaviorRuleAnomalousLocation(try Okta.BehaviorRuleAnomalousLocation.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ANOMALOUS_IP") { return .behaviorRuleAnomalousIp(try Okta.BehaviorRuleAnomalousIP.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ANOMALOUS_DEVICE") { return .behaviorRuleAnomalousDevice(try Okta.BehaviorRuleAnomalousDevice.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("VELOCITY") { return .behaviorRuleVelocity(try Okta.BehaviorRuleVelocity.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ANOMALOUS_ASN") { return .behaviorRuleAsn(try Okta.BehaviorRuleASN.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .behaviorRuleAnomalousLocation(let value): try Okta.BehaviorRuleAnomalousLocation.coder.json(value)
                case .behaviorRuleAnomalousIp(let value): try Okta.BehaviorRuleAnomalousIP.coder.json(value)
                case .behaviorRuleAnomalousDevice(let value): try Okta.BehaviorRuleAnomalousDevice.coder.json(value)
                case .behaviorRuleVelocity(let value): try Okta.BehaviorRuleVelocity.coder.json(value)
                case .behaviorRuleAsn(let value): try Okta.BehaviorRuleASN.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OktaContracts2.Api.V1.Behaviors.Request.CreateBody {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("ANOMALOUS_LOCATION") { return .behaviorRuleAnomalousLocation(try Okta.BehaviorRuleAnomalousLocation.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ANOMALOUS_IP") { return .behaviorRuleAnomalousIp(try Okta.BehaviorRuleAnomalousIP.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ANOMALOUS_DEVICE") { return .behaviorRuleAnomalousDevice(try Okta.BehaviorRuleAnomalousDevice.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("VELOCITY") { return .behaviorRuleVelocity(try Okta.BehaviorRuleVelocity.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ANOMALOUS_ASN") { return .behaviorRuleAsn(try Okta.BehaviorRuleASN.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .behaviorRuleAnomalousLocation(let value): try Okta.BehaviorRuleAnomalousLocation.coder.json(value)
                case .behaviorRuleAnomalousIp(let value): try Okta.BehaviorRuleAnomalousIP.coder.json(value)
                case .behaviorRuleAnomalousDevice(let value): try Okta.BehaviorRuleAnomalousDevice.coder.json(value)
                case .behaviorRuleVelocity(let value): try Okta.BehaviorRuleVelocity.coder.json(value)
                case .behaviorRuleAsn(let value): try Okta.BehaviorRuleASN.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OktaContracts2.Api.V1.Behaviors.Reply.Create {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("ANOMALOUS_LOCATION") { return .behaviorRuleAnomalousLocation(try Okta.BehaviorRuleAnomalousLocation.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ANOMALOUS_IP") { return .behaviorRuleAnomalousIp(try Okta.BehaviorRuleAnomalousIP.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ANOMALOUS_DEVICE") { return .behaviorRuleAnomalousDevice(try Okta.BehaviorRuleAnomalousDevice.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("VELOCITY") { return .behaviorRuleVelocity(try Okta.BehaviorRuleVelocity.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ANOMALOUS_ASN") { return .behaviorRuleAsn(try Okta.BehaviorRuleASN.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .behaviorRuleAnomalousLocation(let value): try Okta.BehaviorRuleAnomalousLocation.coder.json(value)
                case .behaviorRuleAnomalousIp(let value): try Okta.BehaviorRuleAnomalousIP.coder.json(value)
                case .behaviorRuleAnomalousDevice(let value): try Okta.BehaviorRuleAnomalousDevice.coder.json(value)
                case .behaviorRuleVelocity(let value): try Okta.BehaviorRuleVelocity.coder.json(value)
                case .behaviorRuleAsn(let value): try Okta.BehaviorRuleASN.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OktaContracts2.Api.V1.Behaviors.Reply.Get {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("ANOMALOUS_LOCATION") { return .behaviorRuleAnomalousLocation(try Okta.BehaviorRuleAnomalousLocation.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ANOMALOUS_IP") { return .behaviorRuleAnomalousIp(try Okta.BehaviorRuleAnomalousIP.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ANOMALOUS_DEVICE") { return .behaviorRuleAnomalousDevice(try Okta.BehaviorRuleAnomalousDevice.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("VELOCITY") { return .behaviorRuleVelocity(try Okta.BehaviorRuleVelocity.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ANOMALOUS_ASN") { return .behaviorRuleAsn(try Okta.BehaviorRuleASN.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .behaviorRuleAnomalousLocation(let value): try Okta.BehaviorRuleAnomalousLocation.coder.json(value)
                case .behaviorRuleAnomalousIp(let value): try Okta.BehaviorRuleAnomalousIP.coder.json(value)
                case .behaviorRuleAnomalousDevice(let value): try Okta.BehaviorRuleAnomalousDevice.coder.json(value)
                case .behaviorRuleVelocity(let value): try Okta.BehaviorRuleVelocity.coder.json(value)
                case .behaviorRuleAsn(let value): try Okta.BehaviorRuleASN.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OktaContracts2.Api.V1.Behaviors.Request.ReplaceBody {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("ANOMALOUS_LOCATION") { return .behaviorRuleAnomalousLocation(try Okta.BehaviorRuleAnomalousLocation.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ANOMALOUS_IP") { return .behaviorRuleAnomalousIp(try Okta.BehaviorRuleAnomalousIP.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ANOMALOUS_DEVICE") { return .behaviorRuleAnomalousDevice(try Okta.BehaviorRuleAnomalousDevice.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("VELOCITY") { return .behaviorRuleVelocity(try Okta.BehaviorRuleVelocity.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ANOMALOUS_ASN") { return .behaviorRuleAsn(try Okta.BehaviorRuleASN.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .behaviorRuleAnomalousLocation(let value): try Okta.BehaviorRuleAnomalousLocation.coder.json(value)
                case .behaviorRuleAnomalousIp(let value): try Okta.BehaviorRuleAnomalousIP.coder.json(value)
                case .behaviorRuleAnomalousDevice(let value): try Okta.BehaviorRuleAnomalousDevice.coder.json(value)
                case .behaviorRuleVelocity(let value): try Okta.BehaviorRuleVelocity.coder.json(value)
                case .behaviorRuleAsn(let value): try Okta.BehaviorRuleASN.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OktaContracts2.Api.V1.Behaviors.Reply.Replace {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("ANOMALOUS_LOCATION") { return .behaviorRuleAnomalousLocation(try Okta.BehaviorRuleAnomalousLocation.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ANOMALOUS_IP") { return .behaviorRuleAnomalousIp(try Okta.BehaviorRuleAnomalousIP.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ANOMALOUS_DEVICE") { return .behaviorRuleAnomalousDevice(try Okta.BehaviorRuleAnomalousDevice.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("VELOCITY") { return .behaviorRuleVelocity(try Okta.BehaviorRuleVelocity.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ANOMALOUS_ASN") { return .behaviorRuleAsn(try Okta.BehaviorRuleASN.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .behaviorRuleAnomalousLocation(let value): try Okta.BehaviorRuleAnomalousLocation.coder.json(value)
                case .behaviorRuleAnomalousIp(let value): try Okta.BehaviorRuleAnomalousIP.coder.json(value)
                case .behaviorRuleAnomalousDevice(let value): try Okta.BehaviorRuleAnomalousDevice.coder.json(value)
                case .behaviorRuleVelocity(let value): try Okta.BehaviorRuleVelocity.coder.json(value)
                case .behaviorRuleAsn(let value): try Okta.BehaviorRuleASN.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
