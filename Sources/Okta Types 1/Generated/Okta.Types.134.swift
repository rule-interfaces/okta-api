import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BehaviorRuleSettingsAnomalousLocation: Hashable, Sendable, JSON.Coded {
        public var granularity: Okta.BehaviorRuleSettingsAnomalousLocation.Granularity
        @Named("maxEventsUsedForEvaluation")
        public var maxEventsUsedForEvaluation: Int64?
        @Named("minEventsNeededForEvaluation")
        public var minEventsNeededForEvaluation: Int64?
        @Named("radiusKilometers")
        public var radiusKilometers: Int64?

        public init(
            granularity: Okta.BehaviorRuleSettingsAnomalousLocation.Granularity,
            maxEventsUsedForEvaluation: Int64? = nil,
            minEventsNeededForEvaluation: Int64? = nil,
            radiusKilometers: Int64? = nil
        ) {
            self.granularity = granularity
            self.maxEventsUsedForEvaluation = maxEventsUsedForEvaluation
            self.minEventsNeededForEvaluation = minEventsNeededForEvaluation
            self.radiusKilometers = radiusKilometers
        }
    }
}

extension Okta.BehaviorRuleSettingsAnomalousLocation.Granularity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CITY": .city
            case "COUNTRY": .country
            case "LAT_LONG": .latLong
            case "SUBDIVISION": .subdivision
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .city: "CITY"
        case .country: "COUNTRY"
        case .latLong: "LAT_LONG"
        case .subdivision: "SUBDIVISION"
        case .other(let value): value
        }
    }
}

extension Okta.BehaviorRuleSettingsAnomalousLocation {
    public enum Granularity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case city
        case country
        case latLong
        case subdivision
        case other(String)
    }
}
