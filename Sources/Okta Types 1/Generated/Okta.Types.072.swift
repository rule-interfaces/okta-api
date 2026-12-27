public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LinkedObjectDetails: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var title: String
        public let type: Okta.LinkedObjectDetails.TypeValue
        public var description: String?

        public init(name: String, title: String, description: String? = nil) {
            self.name = name
            self.title = title
            self.description = description
            self.type = .user
        }

        private init(name: String, title: String, type: Okta.LinkedObjectDetails.TypeValue, description: String?) {
            self.name = name
            self.title = title
            self.type = type
            self.description = description
        }
    }
}

extension Okta.LinkedObjectDetails.TypeValue {
    public var description: String { rawValue }
}

extension Okta.LinkedObjectDetails {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user = "USER"
    }
}
