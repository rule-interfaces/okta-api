import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WsFederationApplicationSettings: Hashable, Sendable, JSON.Coded {
        @Named("emOptInStatus")
        public var emOptInStatus: Okta.WsFederationApplicationSettings.EmOptInStatus?
        @Named("identityStoreId")
        public var identityStoreId: String?
        @Named("implicitAssignment")
        public var implicitAssignment: Bool?
        @Named("inlineHookId")
        public var inlineHookId: String?
        public var notes: Okta.ApplicationSettingsNotes?
        public var notifications: Okta.ApplicationSettingsNotifications?
        public var app: Okta.WsFederationApplicationSettingsApplication?

        public init(
            emOptInStatus: Okta.WsFederationApplicationSettings.EmOptInStatus? = nil,
            identityStoreId: String? = nil,
            implicitAssignment: Bool? = nil,
            inlineHookId: String? = nil,
            notes: Okta.ApplicationSettingsNotes? = nil,
            notifications: Okta.ApplicationSettingsNotifications? = nil,
            app: Okta.WsFederationApplicationSettingsApplication? = nil
        ) {
            self.emOptInStatus = emOptInStatus
            self.identityStoreId = identityStoreId
            self.implicitAssignment = implicitAssignment
            self.inlineHookId = inlineHookId
            self.notes = notes
            self.notifications = notifications
            self.app = app
        }
    }
}

extension Okta.WsFederationApplicationSettings.EmOptInStatus {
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

extension Okta.WsFederationApplicationSettings {
    public enum EmOptInStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case disabling
        case enabled
        case enabling
        case none
        case other(String)
    }
}
