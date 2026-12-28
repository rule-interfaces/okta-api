import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationSettingsNotificationsVpn: Hashable, Sendable, JSON.Coded {
        public var network: Okta.ApplicationSettingsNotificationsVpnNetwork
        @Named("helpUrl")
        public var helpUrl: String?
        public var message: String?

        public init(network: Okta.ApplicationSettingsNotificationsVpnNetwork, helpUrl: String? = nil, message: String? = nil) {
            self.network = network
            self.helpUrl = helpUrl
            self.message = message
        }
    }
}
