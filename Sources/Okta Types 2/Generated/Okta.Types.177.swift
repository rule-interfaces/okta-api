public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegistrationInlineHookPPData: Hashable, Sendable, JSON.Coded {
        @Named("eventType")
        public var eventType: String?
        @Named("requestType")
        public var requestType: Okta.RegistrationInlineHookPPData.RequestType?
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
        public var data: Okta.RegistrationInlineHookPPData.Data?

        public init(
            eventType: String? = nil,
            requestType: Okta.RegistrationInlineHookPPData.RequestType? = nil,
            source: String? = nil,
            cloudEventVersion: String? = nil,
            contentType: String? = nil,
            eventId: String? = nil,
            eventTime: String? = nil,
            eventTypeVersion: String? = nil,
            data: Okta.RegistrationInlineHookPPData.Data? = nil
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

extension Okta.RegistrationInlineHookPPData.RequestType {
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

extension Okta.RegistrationInlineHookPPData.Data.Context.User {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var groups: Okta.HrefObject?
        public var factors: Okta.HrefObject?

        public init(groups: Okta.HrefObject? = nil, factors: Okta.HrefObject? = nil) {
            self.groups = groups
            self.factors = factors
        }
    }
}

extension Okta.RegistrationInlineHookPPData.Data.Context {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        @Named("passwordChanged")
        public var passwordChanged: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("_links")
        public var links: Okta.RegistrationInlineHookPPData.Data.Context.User.Links?
        public var profile: JSON?
        public var id: String?

        public init(
            passwordChanged: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            links: Okta.RegistrationInlineHookPPData.Data.Context.User.Links? = nil,
            profile: JSON? = nil,
            id: String? = nil
        ) {
            self.passwordChanged = passwordChanged
            self.links = links
            self.profile = profile
            self.id = id
        }
    }
}

extension Okta.RegistrationInlineHookPPData.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Context: Hashable, Sendable, JSON.Coded {
        public var request: Okta.InlineHookRequestObject?
        public var user: Okta.RegistrationInlineHookPPData.Data.Context.User?

        public init(request: Okta.InlineHookRequestObject? = nil, user: Okta.RegistrationInlineHookPPData.Data.Context.User? = nil) {
            self.request = request
            self.user = user
        }
    }
}

extension Okta.RegistrationInlineHookPPData {
    public enum RequestType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case progressiveProfile
        case selfServiceRegistration
        case other(String)
    }
}

extension Okta.RegistrationInlineHookPPData {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var context: Okta.RegistrationInlineHookPPData.Data.Context?
        public var action: String?
        @Named("userProfileUpdate")
        public var userProfileUpdate: JSON?

        public init(context: Okta.RegistrationInlineHookPPData.Data.Context? = nil, action: String? = nil, userProfileUpdate: JSON? = nil) {
            self.context = context
            self.action = action
            self.userProfileUpdate = userProfileUpdate
        }
    }
}
