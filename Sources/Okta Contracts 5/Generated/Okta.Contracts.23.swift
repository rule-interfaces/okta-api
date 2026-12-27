public import Coder
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Okta_Types
public import Okta_Types_1
public import Okta_Types_2

extension OktaContracts5.Api.V1.Ssf {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stream: Stream.Interface, Sendable {
        public protocol Interface {
            var status: OktaContracts5.Api.V1.Ssf.Stream.Status { get }
            var verification: OktaContracts5.Api.V1.Ssf.Stream.Verification { get }
            func get(_ query: OktaContracts5.Api.V1.Ssf.Stream.Request.GetQuery) async throws(Okta.Failure) -> OktaContracts5.Api.V1.Ssf.Stream.Reply.Get
            func create(_ request: OktaContracts5.Api.V1.Ssf.Stream.Request.Create) async throws(Okta.Failure) -> Okta.StreamConfiguration
            func replace(_ request: OktaContracts5.Api.V1.Ssf.Stream.Request.Replace) async throws(Okta.Failure) -> Okta.StreamConfiguration
            func update(_ request: OktaContracts5.Api.V1.Ssf.Stream.Request.Update) async throws(Okta.Failure) -> Okta.StreamConfiguration
            func delete(_ query: OktaContracts5.Api.V1.Ssf.Stream.Request.DeleteQuery) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts5.Api.V1.Ssf.Stream: HTTP.Interface {}

extension OktaContracts5.Api.V1.Ssf.Stream.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/ssf/stream"
        HTTP.Query.form(OktaContracts5.Api.V1.Ssf.Stream.Request.GetQuery.self)
    }
}

extension OktaContracts5.Api.V1.Ssf.Stream.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/ssf/stream"
        HTTP.Body.json(OktaContracts5.Api.V1.Ssf.Stream.Request.Create.self)
    }
}

extension OktaContracts5.Api.V1.Ssf.Stream.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/ssf/stream"
        HTTP.Body.json(OktaContracts5.Api.V1.Ssf.Stream.Request.Replace.self)
    }
}

extension OktaContracts5.Api.V1.Ssf.Stream.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/ssf/stream"
        HTTP.Body.json(OktaContracts5.Api.V1.Ssf.Stream.Request.Update.self)
    }
}

extension OktaContracts5.Api.V1.Ssf.Stream.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/ssf/stream"
        HTTP.Query.form(OktaContracts5.Api.V1.Ssf.Stream.Request.DeleteQuery.self)
    }
}

extension OktaContracts5.Api.V1.Ssf.Stream {
    public enum Request {}
}

extension OktaContracts5.Api.V1.Ssf.Stream.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var streamId: String?

        public init(streamId: String? = nil) {
            self.streamId = streamId
        }
    }
}

extension OktaContracts5.Api.V1.Ssf.Stream.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var delivery: Okta.StreamConfigurationDelivery
        public var eventsRequested: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]
        public var format: String?

        public init(delivery: Okta.StreamConfigurationDelivery, eventsRequested: [Coder::Coder.Text<IETF.RFC.`3986`.URI>], format: String? = nil) {
            self.delivery = delivery
            self.eventsRequested = eventsRequested
            self.format = format
        }
    }
}

extension OktaContracts5.Api.V1.Ssf.Stream.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var delivery: Okta.StreamConfigurationDelivery
        public var eventsRequested: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]
        public var aud: OktaContracts5.Api.V1.Ssf.Stream.Request.Replace.Aud?
        public var eventsDelivered: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]?
        public var eventsSupported: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]?
        public var format: String?
        public var iss: String?
        public var minVerificationInterval: Int64?
        public var streamId: String?

        public init(
            delivery: Okta.StreamConfigurationDelivery,
            eventsRequested: [Coder::Coder.Text<IETF.RFC.`3986`.URI>],
            aud: OktaContracts5.Api.V1.Ssf.Stream.Request.Replace.Aud? = nil,
            eventsDelivered: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]? = nil,
            eventsSupported: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]? = nil,
            format: String? = nil,
            iss: String? = nil,
            minVerificationInterval: Int64? = nil,
            streamId: String? = nil
        ) {
            self.delivery = delivery
            self.eventsRequested = eventsRequested
            self.aud = aud
            self.eventsDelivered = eventsDelivered
            self.eventsSupported = eventsSupported
            self.format = format
            self.iss = iss
            self.minVerificationInterval = minVerificationInterval
            self.streamId = streamId
        }
    }
}

extension OktaContracts5.Api.V1.Ssf.Stream.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var delivery: Okta.StreamConfigurationDelivery
        public var eventsRequested: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]
        public var aud: OktaContracts5.Api.V1.Ssf.Stream.Request.Update.Aud?
        public var eventsDelivered: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]?
        public var eventsSupported: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]?
        public var format: String?
        public var iss: String?
        public var minVerificationInterval: Int64?
        public var streamId: String?

        public init(
            delivery: Okta.StreamConfigurationDelivery,
            eventsRequested: [Coder::Coder.Text<IETF.RFC.`3986`.URI>],
            aud: OktaContracts5.Api.V1.Ssf.Stream.Request.Update.Aud? = nil,
            eventsDelivered: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]? = nil,
            eventsSupported: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]? = nil,
            format: String? = nil,
            iss: String? = nil,
            minVerificationInterval: Int64? = nil,
            streamId: String? = nil
        ) {
            self.delivery = delivery
            self.eventsRequested = eventsRequested
            self.aud = aud
            self.eventsDelivered = eventsDelivered
            self.eventsSupported = eventsSupported
            self.format = format
            self.iss = iss
            self.minVerificationInterval = minVerificationInterval
            self.streamId = streamId
        }
    }
}

extension OktaContracts5.Api.V1.Ssf.Stream.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var streamId: String?

        public init(streamId: String? = nil) {
            self.streamId = streamId
        }
    }
}

extension OktaContracts5.Api.V1.Ssf.Stream {
    public enum Reply {}
}

extension OktaContracts5.Api.V1.Ssf.Stream.Reply {
    public enum Get: Hashable, Sendable, JSON.Coded {
        indirect case list([Okta.StreamConfiguration])
        indirect case streamConfiguration(Okta.StreamConfiguration)
        case other(JSON)
    }
}

extension OktaContracts5.Api.V1.Ssf.Stream.Reply.Get {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Okta.has(json, ["events_requested", "delivery"]) { return .streamConfiguration(try Okta.StreamConfiguration.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Okta.StreamConfiguration.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(Okta.StreamConfiguration.coder).json(value)
                case .streamConfiguration(let value): try Okta.StreamConfiguration.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OktaContracts5.Api.V1.Ssf.Stream.Request.Replace.Aud {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try Coder::Coder.Text<IETF.RFC.`3986`.URI>.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Coder::Coder.Text<IETF.RFC.`3986`.URI>.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try Coder::Coder.Text<IETF.RFC.`3986`.URI>.coder.json(value)
                case .list(let value): try JSON.Array(Coder::Coder.Text<IETF.RFC.`3986`.URI>.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OktaContracts5.Api.V1.Ssf.Stream.Request.Replace {
    public enum Aud: Hashable, Sendable, JSON.Coded {
        indirect case text(Coder::Coder.Text<IETF.RFC.`3986`.URI>)
        indirect case list([Coder::Coder.Text<IETF.RFC.`3986`.URI>])
        case other(JSON)
    }
}

extension OktaContracts5.Api.V1.Ssf.Stream.Request.Update.Aud {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try Coder::Coder.Text<IETF.RFC.`3986`.URI>.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Coder::Coder.Text<IETF.RFC.`3986`.URI>.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try Coder::Coder.Text<IETF.RFC.`3986`.URI>.coder.json(value)
                case .list(let value): try JSON.Array(Coder::Coder.Text<IETF.RFC.`3986`.URI>.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OktaContracts5.Api.V1.Ssf.Stream.Request.Update {
    public enum Aud: Hashable, Sendable, JSON.Coded {
        indirect case text(Coder::Coder.Text<IETF.RFC.`3986`.URI>)
        indirect case list([Coder::Coder.Text<IETF.RFC.`3986`.URI>])
        case other(JSON)
    }
}
