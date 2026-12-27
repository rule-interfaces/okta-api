public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Okta_Types
public import Okta_Types_2

extension OktaContracts2.Api.V1.Behaviors.Lifecycle {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Deactivate: Deactivate.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(behaviorId: String) async throws(Okta.Failure) -> OktaContracts2.Api.V1.Behaviors.Lifecycle.Deactivate.Reply.CallAsFunction
        }
    }
}

extension OktaContracts2.Api.V1.Behaviors.Lifecycle.Deactivate: HTTP.Interface {}

extension OktaContracts2.Api.V1.Behaviors.Lifecycle.Deactivate.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/behaviors"
        \.behaviorId
        "lifecycle/deactivate"
    }
}

extension OktaContracts2.Api.V1.Behaviors.Lifecycle.Deactivate {
    public enum Reply {}
}

extension OktaContracts2.Api.V1.Behaviors.Lifecycle.Deactivate.Reply {
    public enum CallAsFunction: Hashable, Sendable, JSON.Coded {
        indirect case behaviorRuleAnomalousLocation(Okta.BehaviorRuleAnomalousLocation)
        indirect case behaviorRuleAnomalousIp(Okta.BehaviorRuleAnomalousIP)
        indirect case behaviorRuleAnomalousDevice(Okta.BehaviorRuleAnomalousDevice)
        indirect case behaviorRuleVelocity(Okta.BehaviorRuleVelocity)
        indirect case behaviorRuleAsn(Okta.BehaviorRuleASN)
        case other(JSON)
    }
}

extension OktaContracts2.Api.V1.Behaviors.Lifecycle.Deactivate.Reply.CallAsFunction {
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
