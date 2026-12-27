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

extension OktaContracts6.Api.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Zones: Zones.Interface, Sendable {
        public protocol Interface {
            var lifecycle: OktaContracts6.Api.V1.Zones.Lifecycle { get }
            func list(_ query: OktaContracts6.Api.V1.Zones.Request.ListQuery) async throws(Okta.Failure) -> [OktaContracts6.Api.V1.Zones.Reply.List]
            func create(_ request: OktaContracts6.Api.V1.Zones.Request.CreateBody) async throws(Okta.Failure) -> OktaContracts6.Api.V1.Zones.Reply.Create
            func get(zoneId: String) async throws(Okta.Failure) -> OktaContracts6.Api.V1.Zones.Reply.Get
            func replace(zoneId: String, _ request: OktaContracts6.Api.V1.Zones.Request.ReplaceBody) async throws(Okta.Failure) -> OktaContracts6.Api.V1.Zones.Reply.Replace
            func delete(zoneId: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts6.Api.V1.Zones: HTTP.Interface {}

extension OktaContracts6.Api.V1.Zones.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/zones"
        HTTP.Query.form(OktaContracts6.Api.V1.Zones.Request.ListQuery.self)
    }
}

extension OktaContracts6.Api.V1.Zones.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/zones"
        HTTP.Body.json(OktaContracts6.Api.V1.Zones.Request.CreateBody.self)
    }
}

extension OktaContracts6.Api.V1.Zones.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/zones"
        \.zoneId
    }
}

extension OktaContracts6.Api.V1.Zones.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/zones"
        \.zoneId
        HTTP.Body.json(OktaContracts6.Api.V1.Zones.Request.ReplaceBody.self)
    }
}

extension OktaContracts6.Api.V1.Zones.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/zones"
        \.zoneId
    }
}

extension OktaContracts6.Api.V1.Zones {
    public enum Request {}
}

extension OktaContracts6.Api.V1.Zones.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var after: String?
        public var limit: Int32?
        public var filter: String?

        public init(after: String? = nil, limit: Int32? = nil, filter: String? = nil) {
            self.after = after
            self.limit = limit
            self.filter = filter
        }
    }
}

extension OktaContracts6.Api.V1.Zones.Request {
    public enum CreateBody: Hashable, Sendable, JSON.Coded {
        indirect case ipNetworkZone(Okta.IPNetworkZone)
        indirect case dynamicNetworkZone(Okta.DynamicNetworkZone)
        indirect case enhancedDynamicNetworkZone(Okta.EnhancedDynamicNetworkZone)
        case other(JSON)
    }
}

extension OktaContracts6.Api.V1.Zones.Request {
    public enum ReplaceBody: Hashable, Sendable, JSON.Coded {
        indirect case ipNetworkZone(Okta.IPNetworkZone)
        indirect case dynamicNetworkZone(Okta.DynamicNetworkZone)
        indirect case enhancedDynamicNetworkZone(Okta.EnhancedDynamicNetworkZone)
        case other(JSON)
    }
}

extension OktaContracts6.Api.V1.Zones {
    public enum Reply {}
}

extension OktaContracts6.Api.V1.Zones.Reply {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case ipNetworkZone(Okta.IPNetworkZone)
        indirect case dynamicNetworkZone(Okta.DynamicNetworkZone)
        indirect case enhancedDynamicNetworkZone(Okta.EnhancedDynamicNetworkZone)
        case other(JSON)
    }
}

extension OktaContracts6.Api.V1.Zones.Reply {
    public enum Create: Hashable, Sendable, JSON.Coded {
        indirect case ipNetworkZone(Okta.IPNetworkZone)
        indirect case dynamicNetworkZone(Okta.DynamicNetworkZone)
        indirect case enhancedDynamicNetworkZone(Okta.EnhancedDynamicNetworkZone)
        case other(JSON)
    }
}

extension OktaContracts6.Api.V1.Zones.Reply {
    public enum Get: Hashable, Sendable, JSON.Coded {
        indirect case ipNetworkZone(Okta.IPNetworkZone)
        indirect case dynamicNetworkZone(Okta.DynamicNetworkZone)
        indirect case enhancedDynamicNetworkZone(Okta.EnhancedDynamicNetworkZone)
        case other(JSON)
    }
}

extension OktaContracts6.Api.V1.Zones.Reply {
    public enum Replace: Hashable, Sendable, JSON.Coded {
        indirect case ipNetworkZone(Okta.IPNetworkZone)
        indirect case dynamicNetworkZone(Okta.DynamicNetworkZone)
        indirect case enhancedDynamicNetworkZone(Okta.EnhancedDynamicNetworkZone)
        case other(JSON)
    }
}

extension OktaContracts6.Api.V1.Zones.Reply.List {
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

extension OktaContracts6.Api.V1.Zones.Request.CreateBody {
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

extension OktaContracts6.Api.V1.Zones.Reply.Create {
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

extension OktaContracts6.Api.V1.Zones.Reply.Get {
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

extension OktaContracts6.Api.V1.Zones.Request.ReplaceBody {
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

extension OktaContracts6.Api.V1.Zones.Reply.Replace {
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
