public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogTransaction: Hashable, Sendable, JSON.Coded {
        public var detail: JSON?
        public var id: String?
        public var type: String?

        public init(detail: JSON? = nil, id: String? = nil, type: String? = nil) {
            self.detail = detail
            self.id = id
            self.type = type
        }
    }
}
