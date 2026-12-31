public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GracePeriod: Hashable, Sendable, JSON.Coded {
        public var expiry: Okta.GracePeriod.Expiry?
        public var type: Okta.GracePeriod.TypeValue?

        public init(expiry: Okta.GracePeriod.Expiry? = nil, type: Okta.GracePeriod.TypeValue? = nil) {
            self.expiry = expiry
            self.type = type
        }
    }
}

extension Okta.GracePeriod.Expiry {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .dateTime(try Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .dateTime(let value): try Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Okta.GracePeriod.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BY_DATE_TIME": .byDateTime
            case "BY_DURATION": .byDuration
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .byDateTime: "BY_DATE_TIME"
        case .byDuration: "BY_DURATION"
        case .other(let value): value
        }
    }
}

extension Okta.GracePeriod {
    public enum Expiry: Hashable, Sendable, JSON.Coded {
        indirect case dateTime(Coder::Coder.Text<IETF.RFC.`3339`.DateTime>)
        indirect case text(String)
        case other(JSON)
    }
}

extension Okta.GracePeriod {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case byDateTime
        case byDuration
        case other(String)
    }
}
