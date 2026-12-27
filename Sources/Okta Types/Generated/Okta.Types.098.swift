import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FCMPushProvider: Hashable, Sendable, JSON.Coded {
        public var id: String?
        @Named("lastUpdatedDate")
        public var lastUpdatedDate: String?
        public var name: String?
        @Named("providerType")
        public var providerType: Okta.FCMPushProvider.ProviderType?
        @Named("_links")
        public var links: Okta.LinksSelf?
        public var configuration: Okta.FCMConfiguration?

        public init(
            id: String? = nil,
            lastUpdatedDate: String? = nil,
            name: String? = nil,
            providerType: Okta.FCMPushProvider.ProviderType? = nil,
            links: Okta.LinksSelf? = nil,
            configuration: Okta.FCMConfiguration? = nil
        ) {
            self.id = id
            self.lastUpdatedDate = lastUpdatedDate
            self.name = name
            self.providerType = providerType
            self.links = links
            self.configuration = configuration
        }
    }
}

extension Okta.FCMPushProvider.ProviderType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "APNS": .apns
            case "FCM": .fcm
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .apns: "APNS"
        case .fcm: "FCM"
        case .other(let value): value
        }
    }
}

extension Okta.FCMPushProvider {
    public enum ProviderType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case apns
        case fcm
        case other(String)
    }
}
