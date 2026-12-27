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
public import Okta_Types_2

extension OktaContracts5.Api.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PushProviders: PushProviders.Interface, Sendable {
        public protocol Interface {
            func list(_ query: OktaContracts5.Api.V1.PushProviders.Request.ListQuery) async throws(Okta.Failure) -> [OktaContracts5.Api.V1.PushProviders.Reply.List]
            func create(_ request: OktaContracts5.Api.V1.PushProviders.Request.CreateBody) async throws(Okta.Failure) -> OktaContracts5.Api.V1.PushProviders.Reply.Create
            func get(pushProviderId: String) async throws(Okta.Failure) -> OktaContracts5.Api.V1.PushProviders.Reply.Get
            func replace(pushProviderId: String, _ request: OktaContracts5.Api.V1.PushProviders.Request.ReplaceBody) async throws(Okta.Failure) -> OktaContracts5.Api.V1.PushProviders.Reply.Replace
            func delete(pushProviderId: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts5.Api.V1.PushProviders: HTTP.Interface {}

extension OktaContracts5.Api.V1.PushProviders.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/push-providers"
        HTTP.Query.form(OktaContracts5.Api.V1.PushProviders.Request.ListQuery.self)
    }
}

extension OktaContracts5.Api.V1.PushProviders.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/push-providers"
        HTTP.Body.json(OktaContracts5.Api.V1.PushProviders.Request.CreateBody.self)
    }
}

extension OktaContracts5.Api.V1.PushProviders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/push-providers"
        \.pushProviderId
    }
}

extension OktaContracts5.Api.V1.PushProviders.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/push-providers"
        \.pushProviderId
        HTTP.Body.json(OktaContracts5.Api.V1.PushProviders.Request.ReplaceBody.self)
    }
}

extension OktaContracts5.Api.V1.PushProviders.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/push-providers"
        \.pushProviderId
    }
}

extension OktaContracts5.Api.V1.PushProviders {
    public enum Request {}
}

extension OktaContracts5.Api.V1.PushProviders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var type: OktaContracts5.Api.V1.PushProviders.Request.ListQuery.TypeValue?

        public init(type: OktaContracts5.Api.V1.PushProviders.Request.ListQuery.TypeValue? = nil) {
            self.type = type
        }
    }
}

extension OktaContracts5.Api.V1.PushProviders.Request {
    public enum CreateBody: Hashable, Sendable, JSON.Coded {
        indirect case apnsPushProvider(Okta.APNSPushProvider)
        indirect case fcmPushProvider(Okta.FCMPushProvider)
        case other(JSON)
    }
}

extension OktaContracts5.Api.V1.PushProviders.Request {
    public enum ReplaceBody: Hashable, Sendable, JSON.Coded {
        indirect case apnsPushProvider(Okta.APNSPushProvider)
        indirect case fcmPushProvider(Okta.FCMPushProvider)
        case other(JSON)
    }
}

extension OktaContracts5.Api.V1.PushProviders {
    public enum Reply {}
}

extension OktaContracts5.Api.V1.PushProviders.Reply {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case apnsPushProvider(Okta.APNSPushProvider)
        indirect case fcmPushProvider(Okta.FCMPushProvider)
        case other(JSON)
    }
}

extension OktaContracts5.Api.V1.PushProviders.Reply {
    public enum Create: Hashable, Sendable, JSON.Coded {
        indirect case apnsPushProvider(Okta.APNSPushProvider)
        indirect case fcmPushProvider(Okta.FCMPushProvider)
        case other(JSON)
    }
}

extension OktaContracts5.Api.V1.PushProviders.Reply {
    public enum Get: Hashable, Sendable, JSON.Coded {
        indirect case apnsPushProvider(Okta.APNSPushProvider)
        indirect case fcmPushProvider(Okta.FCMPushProvider)
        case other(JSON)
    }
}

extension OktaContracts5.Api.V1.PushProviders.Reply {
    public enum Replace: Hashable, Sendable, JSON.Coded {
        indirect case apnsPushProvider(Okta.APNSPushProvider)
        indirect case fcmPushProvider(Okta.FCMPushProvider)
        case other(JSON)
    }
}

extension OktaContracts5.Api.V1.PushProviders.Request.ListQuery.TypeValue {
    public var description: String { rawValue }
}

extension OktaContracts5.Api.V1.PushProviders.Request.ListQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case apns = "APNS"
        case fcm = "FCM"
    }
}

extension OktaContracts5.Api.V1.PushProviders.Reply.List {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["providerType"] == .string("APNS") { return .apnsPushProvider(try Okta.APNSPushProvider.coder.parse(json: json)) }
                if json.isObject && json["providerType"] == .string("FCM") { return .fcmPushProvider(try Okta.FCMPushProvider.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .apnsPushProvider(let value): try Okta.APNSPushProvider.coder.json(value)
                case .fcmPushProvider(let value): try Okta.FCMPushProvider.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OktaContracts5.Api.V1.PushProviders.Request.CreateBody {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["providerType"] == .string("APNS") { return .apnsPushProvider(try Okta.APNSPushProvider.coder.parse(json: json)) }
                if json.isObject && json["providerType"] == .string("FCM") { return .fcmPushProvider(try Okta.FCMPushProvider.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .apnsPushProvider(let value): try Okta.APNSPushProvider.coder.json(value)
                case .fcmPushProvider(let value): try Okta.FCMPushProvider.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OktaContracts5.Api.V1.PushProviders.Reply.Create {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["providerType"] == .string("APNS") { return .apnsPushProvider(try Okta.APNSPushProvider.coder.parse(json: json)) }
                if json.isObject && json["providerType"] == .string("FCM") { return .fcmPushProvider(try Okta.FCMPushProvider.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .apnsPushProvider(let value): try Okta.APNSPushProvider.coder.json(value)
                case .fcmPushProvider(let value): try Okta.FCMPushProvider.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OktaContracts5.Api.V1.PushProviders.Reply.Get {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["providerType"] == .string("APNS") { return .apnsPushProvider(try Okta.APNSPushProvider.coder.parse(json: json)) }
                if json.isObject && json["providerType"] == .string("FCM") { return .fcmPushProvider(try Okta.FCMPushProvider.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .apnsPushProvider(let value): try Okta.APNSPushProvider.coder.json(value)
                case .fcmPushProvider(let value): try Okta.FCMPushProvider.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OktaContracts5.Api.V1.PushProviders.Request.ReplaceBody {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["providerType"] == .string("APNS") { return .apnsPushProvider(try Okta.APNSPushProvider.coder.parse(json: json)) }
                if json.isObject && json["providerType"] == .string("FCM") { return .fcmPushProvider(try Okta.FCMPushProvider.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .apnsPushProvider(let value): try Okta.APNSPushProvider.coder.json(value)
                case .fcmPushProvider(let value): try Okta.FCMPushProvider.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OktaContracts5.Api.V1.PushProviders.Reply.Replace {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["providerType"] == .string("APNS") { return .apnsPushProvider(try Okta.APNSPushProvider.coder.parse(json: json)) }
                if json.isObject && json["providerType"] == .string("FCM") { return .fcmPushProvider(try Okta.FCMPushProvider.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .apnsPushProvider(let value): try Okta.APNSPushProvider.coder.json(value)
                case .fcmPushProvider(let value): try Okta.FCMPushProvider.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
