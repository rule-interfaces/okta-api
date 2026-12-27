public import JSON
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventSubscriptions: Hashable, Sendable, JSON.Coded {
        public var items: [String]
        public let type: Okta.EventSubscriptions.TypeValue
        public var filter: Okta.EventHookFilters?

        public init(items: [String], filter: Okta.EventHookFilters? = nil) {
            self.items = items
            self.filter = filter
            self.type = .eventType
        }

        private init(items: [String], type: Okta.EventSubscriptions.TypeValue, filter: Okta.EventHookFilters?) {
            self.items = items
            self.type = type
            self.filter = filter
        }
    }
}

extension Okta.EventSubscriptions.TypeValue {
    public var description: String { rawValue }
}

extension Okta.EventSubscriptions {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case eventType = "EVENT_TYPE"
    }
}
