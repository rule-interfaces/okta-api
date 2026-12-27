public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeatureStage: Hashable, Sendable, JSON.Coded {
        public var state: Okta.FeatureStage.State?
        public var value: Okta.FeatureStage.Value?

        public init(state: Okta.FeatureStage.State? = nil, value: Okta.FeatureStage.Value? = nil) {
            self.state = state
            self.value = value
        }
    }
}

extension Okta.FeatureStage.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CLOSED": .closed
            case "OPEN": .open
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .closed: "CLOSED"
        case .open: "OPEN"
        case .other(let value): value
        }
    }
}

extension Okta.FeatureStage.Value {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BETA": .beta
            case "EA": .ea
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .beta: "BETA"
        case .ea: "EA"
        case .other(let value): value
        }
    }
}

extension Okta.FeatureStage {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case closed
        case open
        case other(String)
    }
}

extension Okta.FeatureStage {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case beta
        case ea
        case other(String)
    }
}
