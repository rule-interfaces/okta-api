public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Okta_Types
public import Okta_Types_1

extension OktaContracts3.Api.V1.Directories.Groups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Query: Query.Interface, Sendable {
        public protocol Interface {
            func create(appInstanceId: String, groupId: String, _ request: OktaContracts3.Api.V1.Directories.Groups.Query.Request.Create) async throws(Okta.Failure) -> Okta.GroupQueryResponse
            func get(
                appInstanceId: String,
                groupId: String,
                resultId: String
            ) async throws(Okta.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, OktaContracts3.Api.V1.Directories.Groups.Query.Reply.GetReply>
        }
    }
}

extension OktaContracts3.Api.V1.Directories.Groups.Query: HTTP.Interface {}

extension OktaContracts3.Api.V1.Directories.Groups.Query.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/directories"
        \.appInstanceId
        "groups"
        \.groupId
        "query"
        HTTP.Body.json(OktaContracts3.Api.V1.Directories.Groups.Query.Request.Create.self)
    }
}

extension OktaContracts3.Api.V1.Directories.Groups.Query.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/directories"
        \.appInstanceId
        "groups"
        \.groupId
        "query"
        \.resultId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Cases<OktaContracts3.Api.V1.Directories.Groups.Query.Reply.GetReply>>, Okta.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), OktaContracts3.Api.V1.Directories.Groups.Query.Reply.GetReply.coder), or: Okta.Failure.refusal)
    }
}

extension OktaContracts3.Api.V1.Directories.Groups.Query {
    public enum Request {}
}

extension OktaContracts3.Api.V1.Directories.Groups.Query.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var attributes: [String]

        public init(attributes: [String]) {
            self.attributes = attributes
        }
    }
}

extension OktaContracts3.Api.V1.Directories.Groups.Query {
    public enum Reply {}
}

extension OktaContracts3.Api.V1.Directories.Groups.Query.Reply {
    public enum GetReply: Hashable, Sendable {
        case ok(Okta.GroupProfileResult)
        case accepted
    }
}

extension OktaContracts3.Api.V1.Directories.Groups.Query.Reply.GetReply {
    static var coder: HTTP.Reply.Cases<OktaContracts3.Api.V1.Directories.Groups.Query.Reply.GetReply> {
        .init(
            reading: { (status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch status.code {
                case 200: .ok(try HTTP.Reply.JSON(Okta.GroupProfileResult.coder).parse(&reply))
                case 202: .accepted
                default: throw .malformed
                }
            },
            writing: { (value: OktaContracts3.Api.V1.Directories.Groups.Query.Reply.GetReply, status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch (value, status.code) {
                case (.ok(let value), 200): try HTTP.Reply.JSON(Okta.GroupProfileResult.coder).serialize(value, into: &reply)
                case (.accepted, 202): break
                default: throw .unprintable
                }
            }
        )
    }
}
