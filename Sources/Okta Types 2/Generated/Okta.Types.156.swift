import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventHookFilters: Hashable, Sendable, JSON.Coded {
        @Named("eventFilterMap")
        public var eventFilterMap: [Okta.EventHookFilterMapObject]?
        public var type: String?

        public init(eventFilterMap: [Okta.EventHookFilterMapObject]? = nil, type: String? = nil) {
            self.eventFilterMap = eventFilterMap
            self.type = type
        }
    }
}
