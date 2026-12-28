public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AcsEndpoint: Hashable, Sendable, JSON.Coded {
        public var index: Int64
        public var url: String

        public init(index: Int64, url: String) {
            self.index = index
            self.url = url
        }
    }
}
