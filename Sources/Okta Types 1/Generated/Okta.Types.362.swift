public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SamlSpCertificate: Hashable, Sendable, JSON.Coded {
        public var x5c: [String]?

        public init(x5c: [String]? = nil) {
            self.x5c = x5c
        }
    }
}
