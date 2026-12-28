import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PasswordImportRequestExecute: Hashable, Sendable, JSON.Coded {
        @Named("cloudEventVersion")
        public var cloudEventVersion: String?
        @Named("contentType")
        public var contentType: String?
        @Named("eventId")
        public var eventId: String?
        @Named("eventTime")
        public var eventTime: String?
        @Named("eventTypeVersion")
        public var eventTypeVersion: String?
        public var data: Okta.PasswordImportRequestData?
        @Named("eventType")
        public var eventType: String?
        public var source: String?

        public init(
            cloudEventVersion: String? = nil,
            contentType: String? = nil,
            eventId: String? = nil,
            eventTime: String? = nil,
            eventTypeVersion: String? = nil,
            data: Okta.PasswordImportRequestData? = nil,
            eventType: String? = nil,
            source: String? = nil
        ) {
            self.cloudEventVersion = cloudEventVersion
            self.contentType = contentType
            self.eventId = eventId
            self.eventTime = eventTime
            self.eventTypeVersion = eventTypeVersion
            self.data = data
            self.eventType = eventType
            self.source = source
        }
    }
}
