public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Okta_Types
public import Okta_Types_1
public import Okta_Types_2

extension OktaContracts4.Api.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct LogStreams: LogStreams.Interface, Sendable {
        public protocol Interface {
            var lifecycle: OktaContracts4.Api.V1.LogStreams.Lifecycle { get }
            func list(_ query: OktaContracts4.Api.V1.LogStreams.Request.ListQuery) async throws(Okta.Failure) -> [OktaContracts4.Api.V1.LogStreams.Reply.List]
            func create(_ request: OktaContracts4.Api.V1.LogStreams.Request.CreateBody) async throws(Okta.Failure) -> OktaContracts4.Api.V1.LogStreams.Reply.Create
            func get(logStreamId: String) async throws(Okta.Failure) -> OktaContracts4.Api.V1.LogStreams.Reply.Get
            func replace(logStreamId: String, _ request: OktaContracts4.Api.V1.LogStreams.Request.ReplaceBody) async throws(Okta.Failure) -> OktaContracts4.Api.V1.LogStreams.Reply.Replace
            func delete(logStreamId: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts4.Api.V1.LogStreams: HTTP.Interface {}

extension OktaContracts4.Api.V1.LogStreams.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/logStreams"
        HTTP.Query.form(OktaContracts4.Api.V1.LogStreams.Request.ListQuery.self)
    }
}

extension OktaContracts4.Api.V1.LogStreams.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/logStreams"
        HTTP.Body.json(OktaContracts4.Api.V1.LogStreams.Request.CreateBody.self)
    }
}

extension OktaContracts4.Api.V1.LogStreams.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/logStreams"
        \.logStreamId
    }
}

extension OktaContracts4.Api.V1.LogStreams.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/logStreams"
        \.logStreamId
        HTTP.Body.json(OktaContracts4.Api.V1.LogStreams.Request.ReplaceBody.self)
    }
}

extension OktaContracts4.Api.V1.LogStreams.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/logStreams"
        \.logStreamId
    }
}

extension OktaContracts4.Api.V1.LogStreams {
    public enum Request {}
}

extension OktaContracts4.Api.V1.LogStreams.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var after: String?
        public var limit: Int64?
        public var filter: String?

        public init(after: String? = nil, limit: Int64? = nil, filter: String? = nil) {
            self.after = after
            self.limit = limit
            self.filter = filter
        }
    }
}

extension OktaContracts4.Api.V1.LogStreams.Request {
    public enum CreateBody: Hashable, Sendable, JSON.Coded {
        indirect case logStreamAws(Okta.LogStreamAws)
        indirect case logStreamSplunk(Okta.LogStreamSplunk)
        case other(JSON)
    }
}

extension OktaContracts4.Api.V1.LogStreams.Request {
    public enum ReplaceBody: Hashable, Sendable, JSON.Coded {
        indirect case logStreamAwsPutSchema(Okta.LogStreamAwsPutSchema)
        indirect case logStreamSplunkPutSchema(Okta.LogStreamSplunkPutSchema)
        case other(JSON)
    }
}

extension OktaContracts4.Api.V1.LogStreams {
    public enum Reply {}
}

extension OktaContracts4.Api.V1.LogStreams.Reply {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case logStreamAws(Okta.LogStreamAws)
        indirect case logStreamSplunk(Okta.LogStreamSplunk)
        case other(JSON)
    }
}

extension OktaContracts4.Api.V1.LogStreams.Reply {
    public enum Create: Hashable, Sendable, JSON.Coded {
        indirect case logStreamAws(Okta.LogStreamAws)
        indirect case logStreamSplunk(Okta.LogStreamSplunk)
        case other(JSON)
    }
}

extension OktaContracts4.Api.V1.LogStreams.Reply {
    public enum Get: Hashable, Sendable, JSON.Coded {
        indirect case logStreamAws(Okta.LogStreamAws)
        indirect case logStreamSplunk(Okta.LogStreamSplunk)
        case other(JSON)
    }
}

extension OktaContracts4.Api.V1.LogStreams.Reply {
    public enum Replace: Hashable, Sendable, JSON.Coded {
        indirect case logStreamAws(Okta.LogStreamAws)
        indirect case logStreamSplunk(Okta.LogStreamSplunk)
        case other(JSON)
    }
}

extension OktaContracts4.Api.V1.LogStreams.Reply.List {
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

extension OktaContracts4.Api.V1.LogStreams.Request.CreateBody {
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

extension OktaContracts4.Api.V1.LogStreams.Reply.Create {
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

extension OktaContracts4.Api.V1.LogStreams.Reply.Get {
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

extension OktaContracts4.Api.V1.LogStreams.Request.ReplaceBody {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("aws_eventbridge") { return .logStreamAwsPutSchema(try Okta.LogStreamAwsPutSchema.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("splunk_cloud_logstreaming") { return .logStreamSplunkPutSchema(try Okta.LogStreamSplunkPutSchema.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .logStreamAwsPutSchema(let value): try Okta.LogStreamAwsPutSchema.coder.json(value)
                case .logStreamSplunkPutSchema(let value): try Okta.LogStreamSplunkPutSchema.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OktaContracts4.Api.V1.LogStreams.Reply.Replace {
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
