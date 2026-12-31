import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Saml11ApplicationSettings: Hashable, Sendable, JSON.Coded {
        @Named("emOptInStatus")
        public var emOptInStatus: Okta.Saml11ApplicationSettings.EmOptInStatus?
        @Named("identityStoreId")
        public var identityStoreId: String?
        @Named("implicitAssignment")
        public var implicitAssignment: Bool?
        @Named("inlineHookId")
        public var inlineHookId: String?
        public var notes: Okta.ApplicationSettingsNotes?
        public var notifications: Okta.ApplicationSettingsNotifications?
        public var app: JSON?
        @Named("signOn")
        public var signOn: Okta.Saml11ApplicationSettingsSignOn?

        public init(
            emOptInStatus: Okta.Saml11ApplicationSettings.EmOptInStatus? = nil,
            identityStoreId: String? = nil,
            implicitAssignment: Bool? = nil,
            inlineHookId: String? = nil,
            notes: Okta.ApplicationSettingsNotes? = nil,
            notifications: Okta.ApplicationSettingsNotifications? = nil,
            app: JSON? = nil,
            signOn: Okta.Saml11ApplicationSettingsSignOn? = nil
        ) {
            self.emOptInStatus = emOptInStatus
            self.identityStoreId = identityStoreId
            self.implicitAssignment = implicitAssignment
            self.inlineHookId = inlineHookId
            self.notes = notes
            self.notifications = notifications
            self.app = app
            self.signOn = signOn
        }
    }
}

extension Okta.Saml11ApplicationSettings.EmOptInStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DISABLED": .disabled
            case "DISABLING": .disabling
            case "ENABLED": .enabled
            case "ENABLING": .enabling
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "DISABLED"
        case .disabling: "DISABLING"
        case .enabled: "ENABLED"
        case .enabling: "ENABLING"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension Okta.Saml11ApplicationSettings {
    public enum EmOptInStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case disabling
        case enabled
        case enabling
        case none
        case other(String)
    }
}
