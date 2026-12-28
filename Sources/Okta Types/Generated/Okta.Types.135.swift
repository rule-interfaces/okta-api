import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenIdConnectApplicationSettings: Hashable, Sendable, JSON.Coded {
        @Named("emOptInStatus")
        public var emOptInStatus: Okta.OpenIdConnectApplicationSettings.EmOptInStatus?
        @Named("identityStoreId")
        public var identityStoreId: String?
        @Named("implicitAssignment")
        public var implicitAssignment: Bool?
        @Named("inlineHookId")
        public var inlineHookId: String?
        public var notes: Okta.ApplicationSettingsNotes?
        public var notifications: Okta.ApplicationSettingsNotifications?
        @Named("oauthClient")
        public var oauthClient: Okta.OpenIdConnectApplicationSettingsClient?

        @inline(never)
        public init(
            emOptInStatus: Okta.OpenIdConnectApplicationSettings.EmOptInStatus? = nil,
            identityStoreId: String? = nil,
            implicitAssignment: Bool? = nil,
            inlineHookId: String? = nil,
            notes: Okta.ApplicationSettingsNotes? = nil,
            notifications: Okta.ApplicationSettingsNotifications? = nil,
            oauthClient: Okta.OpenIdConnectApplicationSettingsClient? = nil
        ) {
            self.emOptInStatus = emOptInStatus
            self.identityStoreId = identityStoreId
            self.implicitAssignment = implicitAssignment
            self.inlineHookId = inlineHookId
            self.notes = notes
            self.notifications = notifications
            self.oauthClient = oauthClient
        }
    }
}

extension Okta.OpenIdConnectApplicationSettings.EmOptInStatus {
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

extension Okta.OpenIdConnectApplicationSettings {
    public enum EmOptInStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case disabling
        case enabled
        case enabling
        case none
        case other(String)
    }
}
