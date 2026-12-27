public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationSettingsNotificationsVpnNetwork: Hashable, Sendable, JSON.Coded {
        public var connection: Okta.ApplicationSettingsNotificationsVpnNetwork.Connection?
        public var exclude: [String]?
        public var include: [String]?

        public init(connection: Okta.ApplicationSettingsNotificationsVpnNetwork.Connection? = nil, exclude: [String]? = nil, include: [String]? = nil) {
            self.connection = connection
            self.exclude = exclude
            self.include = include
        }
    }
}

extension Okta.ApplicationSettingsNotificationsVpnNetwork.Connection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DISABLED": .disabled
            case "ANYWHERE": .anywhere
            case "ON_NETWORK": .onNetwork
            case "OFF_NETWORK": .offNetwork
            case "ZONE": .zone
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "DISABLED"
        case .anywhere: "ANYWHERE"
        case .onNetwork: "ON_NETWORK"
        case .offNetwork: "OFF_NETWORK"
        case .zone: "ZONE"
        case .other(let value): value
        }
    }
}

extension Okta.ApplicationSettingsNotificationsVpnNetwork {
    public enum Connection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case anywhere
        case onNetwork
        case offNetwork
        case zone
        case other(String)
    }
}
