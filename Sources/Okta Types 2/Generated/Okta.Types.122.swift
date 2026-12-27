public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamConfiguration: Hashable, Sendable, JSON.Coded {
        public var delivery: Okta.StreamConfigurationDelivery
        public var eventsRequested: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]
        public var aud: Okta.StreamConfiguration.Aud?
        public var eventsDelivered: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]?
        public var eventsSupported: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]?
        public var format: String?
        public var iss: String?
        public var minVerificationInterval: Int64?
        public var streamId: String?

        public init(
            delivery: Okta.StreamConfigurationDelivery,
            eventsRequested: [Coder::Coder.Text<IETF.RFC.`3986`.URI>],
            aud: Okta.StreamConfiguration.Aud? = nil,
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

extension Okta.StreamConfiguration.Aud {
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

extension Okta.StreamConfiguration {
    public enum Aud: Hashable, Sendable, JSON.Coded {
        indirect case text(Coder::Coder.Text<IETF.RFC.`3986`.URI>)
        indirect case list([Coder::Coder.Text<IETF.RFC.`3986`.URI>])
        case other(JSON)
    }
}
