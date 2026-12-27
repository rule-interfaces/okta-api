import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TelephonyRequestData: Hashable, Sendable, JSON.Coded {
        public var context: Okta.TelephonyRequestData.Context?
        @Named("messageProfile")
        public var messageProfile: Okta.TelephonyRequestData.MessageProfile?
        @Named("userProfile")
        public var userProfile: Okta.TelephonyRequestData.UserProfile?

        public init(context: Okta.TelephonyRequestData.Context? = nil, messageProfile: Okta.TelephonyRequestData.MessageProfile? = nil, userProfile: Okta.TelephonyRequestData.UserProfile? = nil) {
            self.context = context
            self.messageProfile = messageProfile
            self.userProfile = userProfile
        }
    }
}

extension Okta.TelephonyRequestData {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Context: Hashable, Sendable, JSON.Coded {
        public var request: Okta.InlineHookRequestObject?

        public init(request: Okta.InlineHookRequestObject? = nil) {
            self.request = request
        }
    }
}

extension Okta.TelephonyRequestData {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageProfile: Hashable, Sendable, JSON.Coded {
        @Named("msgTemplate")
        public var msgTemplate: String?
        @Named("phoneNumber")
        public var phoneNumber: String?
        @Named("otpExpires")
        public var otpExpires: String?
        @Named("deliveryChannel")
        public var deliveryChannel: String?
        @Named("otpCode")
        public var otpCode: String?
        public var locale: String?

        public init(msgTemplate: String? = nil, phoneNumber: String? = nil, otpExpires: String? = nil, deliveryChannel: String? = nil, otpCode: String? = nil, locale: String? = nil) {
            self.msgTemplate = msgTemplate
            self.phoneNumber = phoneNumber
            self.otpExpires = otpExpires
            self.deliveryChannel = deliveryChannel
            self.otpCode = otpCode
            self.locale = locale
        }
    }
}

extension Okta.TelephonyRequestData {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserProfile: Hashable, Sendable, JSON.Coded {
        @Named("firstName")
        public var firstName: String?
        @Named("lastName")
        public var lastName: String?
        public var login: String?
        @Named("userId")
        public var userId: String?

        public init(firstName: String? = nil, lastName: String? = nil, login: String? = nil, userId: String? = nil) {
            self.firstName = firstName
            self.lastName = lastName
            self.login = login
            self.userId = userId
        }
    }
}
