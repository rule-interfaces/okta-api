public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Okta_Types
public import Okta_Types_1

extension OktaContracts3.Api.V1.Dr {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Failover: Failover.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: OktaContracts3.Api.V1.Dr.Failover.RequestValues.CallAsFunctionBody) async throws(Okta.Failure) -> OktaContracts3.Api.V1.Dr.Failover.Reply.CallAsFunction
        }
    }
}

extension OktaContracts3.Api.V1.Dr.Failover: HTTP.Interface {}

extension OktaContracts3.Api.V1.Dr.Failover.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/dr/failover"
        HTTP.Body.json(OktaContracts3.Api.V1.Dr.Failover.RequestValues.CallAsFunctionBody.self)
        HTTP.Target.Origin("https://drapp.yourOrgSubDomain.okta.com")
    }
}

extension OktaContracts3.Api.V1.Dr.Failover {
    public enum RequestValues {}
}

extension OktaContracts3.Api.V1.Dr.Failover.RequestValues {
    public enum CallAsFunctionBody: Hashable, Sendable, JSON.Coded {
        indirect case failoverRequestSchema(Okta.FailoverRequestSchema)
        indirect case emptyRequestSchema(JSON)
        case other(JSON)
    }
}

extension OktaContracts3.Api.V1.Dr.Failover {
    public enum Reply {}
}

extension OktaContracts3.Api.V1.Dr.Failover.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var results: [OktaContracts3.Api.V1.Dr.Failover.Reply.CallAsFunction.Results]?

        public init(results: [OktaContracts3.Api.V1.Dr.Failover.Reply.CallAsFunction.Results]? = nil) {
            self.results = results
        }
    }
}

extension OktaContracts3.Api.V1.Dr.Failover.RequestValues.CallAsFunctionBody {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .failoverRequestSchema(try Okta.FailoverRequestSchema.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .emptyRequestSchema(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .failoverRequestSchema(let value): try Okta.FailoverRequestSchema.coder.json(value)
                case .emptyRequestSchema(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OktaContracts3.Api.V1.Dr.Failover.Reply.CallAsFunction {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Results: Hashable, Sendable, JSON.Coded {
        public var domain: String?
        public var message: String?

        public init(domain: String? = nil, message: String? = nil) {
            self.domain = domain
            self.message = message
        }
    }
}
