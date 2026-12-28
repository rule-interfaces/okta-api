public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IDVAuthorizationEndpoint: Hashable, Sendable, JSON.Coded {
        public var binding: String?
        public var url: String?

        public init(binding: String? = nil, url: String? = nil) {
            self.binding = binding
            self.url = url
        }
    }
}
