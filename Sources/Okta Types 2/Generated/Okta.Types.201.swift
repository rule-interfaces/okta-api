public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationSettingsNotifications: Hashable, Sendable, JSON.Coded {
        public var vpn: Okta.ApplicationSettingsNotificationsVpn?

        public init(vpn: Okta.ApplicationSettingsNotificationsVpn? = nil) {
            self.vpn = vpn
        }
    }
}
