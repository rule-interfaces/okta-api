public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserClassification: Hashable, Sendable, JSON.Coded {
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var type: Okta.UserClassification.TypeValue?

        public init(lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, type: Okta.UserClassification.TypeValue? = nil) {
            self.lastUpdated = lastUpdated
            self.type = type
        }
    }
}

extension Okta.UserClassification.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LITE": .lite
            case "STANDARD": .standard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .lite: "LITE"
        case .standard: "STANDARD"
        case .other(let value): value
        }
    }
}

extension Okta.UserClassification {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case lite
        case standard
        case other(String)
    }
}
