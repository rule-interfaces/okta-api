public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Okta_Types
public import Okta_Types_2

extension OktaContracts4.Api.V1.LogStreams.Lifecycle {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Deactivate: Deactivate.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(logStreamId: String) async throws(Okta.Failure) -> OktaContracts4.Api.V1.LogStreams.Lifecycle.Deactivate.Reply.CallAsFunction
        }
    }
}

extension OktaContracts4.Api.V1.LogStreams.Lifecycle.Deactivate: HTTP.Interface {}

extension OktaContracts4.Api.V1.LogStreams.Lifecycle.Deactivate.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/logStreams"
        \.logStreamId
        "lifecycle/deactivate"
    }
}

extension OktaContracts4.Api.V1.LogStreams.Lifecycle.Deactivate {
    public enum Reply {}
}

extension OktaContracts4.Api.V1.LogStreams.Lifecycle.Deactivate.Reply {
    public enum CallAsFunction: Hashable, Sendable, JSON.Coded {
        indirect case logStreamAws(Okta.LogStreamAws)
        indirect case logStreamSplunk(Okta.LogStreamSplunk)
        case other(JSON)
    }
}

extension OktaContracts4.Api.V1.LogStreams.Lifecycle.Deactivate.Reply.CallAsFunction {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("aws_eventbridge") { return .logStreamAws(try Okta.LogStreamAws.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("splunk_cloud_logstreaming") { return .logStreamSplunk(try Okta.LogStreamSplunk.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .logStreamAws(let value): try Okta.LogStreamAws.coder.json(value)
                case .logStreamSplunk(let value): try Okta.LogStreamSplunk.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
