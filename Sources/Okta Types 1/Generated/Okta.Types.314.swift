import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogGeographicalContext: Hashable, Sendable, JSON.Coded {
        public var city: String?
        public var country: String?
        public var geolocation: Okta.LogGeolocation?
        @Named("postalCode")
        public var postalCode: String?
        public var state: String?

        public init(city: String? = nil, country: String? = nil, geolocation: Okta.LogGeolocation? = nil, postalCode: String? = nil, state: String? = nil) {
            self.city = city
            self.country = country
            self.geolocation = geolocation
            self.postalCode = postalCode
            self.state = state
        }
    }
}
