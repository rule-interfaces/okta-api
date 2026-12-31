public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkZoneLocation: Hashable, Sendable, JSON.Coded {
        public var country: String?
        public var region: String?

        public init(country: String? = nil, region: String? = nil) {
            self.country = country
            self.region = region
        }
    }
}
