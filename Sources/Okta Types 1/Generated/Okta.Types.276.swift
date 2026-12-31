public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChromeBrowserVersion: Hashable, Sendable, JSON.Coded {
        public var minimum: String?

        public init(minimum: String? = nil) {
            self.minimum = minimum
        }
    }
}

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OSVersionThreeComponents: Hashable, Sendable, JSON.Coded {
        public var minimum: String?

        public init(minimum: String? = nil) {
            self.minimum = minimum
        }
    }
}
