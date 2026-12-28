import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegistrationInlineHookSSRData: Hashable, Sendable, JSON.Coded {
        @Named("eventType")
        public var eventType: String?
        @Named("requestType")
        public var requestType: Okta.RegistrationInlineHookSSRData.RequestType?
        public var source: String?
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
        public var data: Okta.RegistrationInlineHookSSRData.Data?

        public init(
            eventType: String? = nil,
            requestType: Okta.RegistrationInlineHookSSRData.RequestType? = nil,
            source: String? = nil,
            cloudEventVersion: String? = nil,
            contentType: String? = nil,
            eventId: String? = nil,
            eventTime: String? = nil,
            eventTypeVersion: String? = nil,
            data: Okta.RegistrationInlineHookSSRData.Data? = nil
        ) {
            self.eventType = eventType
            self.requestType = requestType
            self.source = source
            self.cloudEventVersion = cloudEventVersion
            self.contentType = contentType
            self.eventId = eventId
            self.eventTime = eventTime
            self.eventTypeVersion = eventTypeVersion
            self.data = data
        }
    }
}

extension Okta.RegistrationInlineHookSSRData.RequestType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "progressive.profile": .progressiveProfile
            case "self.service.registration": .selfServiceRegistration
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .progressiveProfile: "progressive.profile"
        case .selfServiceRegistration: "self.service.registration"
        case .other(let value): value
        }
    }
}

extension Okta.RegistrationInlineHookSSRData.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Context: Hashable, Sendable, JSON.Coded {
        public var request: Okta.InlineHookRequestObject?

        public init(request: Okta.InlineHookRequestObject? = nil) {
            self.request = request
        }
    }
}

extension Okta.RegistrationInlineHookSSRData {
    public enum RequestType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case progressiveProfile
        case selfServiceRegistration
        case other(String)
    }
}

extension Okta.RegistrationInlineHookSSRData {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var context: Okta.RegistrationInlineHookSSRData.Data.Context?
        public var action: String?
        @Named("userProfile")
        public var userProfile: JSON?

        public init(context: Okta.RegistrationInlineHookSSRData.Data.Context? = nil, action: String? = nil, userProfile: JSON? = nil) {
            self.context = context
            self.action = action
            self.userProfile = userProfile
        }
    }
}
