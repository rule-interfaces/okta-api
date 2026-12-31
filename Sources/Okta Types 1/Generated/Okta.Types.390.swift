import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeviceContextProvider: Hashable, Sendable, JSON.Coded {
        public var key: Okta.DeviceContextProvider.Key
        public var id: String?
        @Named("userIdentification")
        public var userIdentification: Okta.DeviceContextProvider.UserIdentification?

        public init(key: Okta.DeviceContextProvider.Key, id: String? = nil, userIdentification: Okta.DeviceContextProvider.UserIdentification? = nil) {
            self.key = key
            self.id = id
            self.userIdentification = userIdentification
        }
    }
}

extension Okta.DeviceContextProvider.Key {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OKTA_VERIFY": .oktaVerify
            case "CHROME_DEVICE_TRUST": .chromeDeviceTrust
            case "DEVICE_POSTURE_IDP": .devicePostureIdp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .oktaVerify: "OKTA_VERIFY"
        case .chromeDeviceTrust: "CHROME_DEVICE_TRUST"
        case .devicePostureIdp: "DEVICE_POSTURE_IDP"
        case .other(let value): value
        }
    }
}

extension Okta.DeviceContextProvider.UserIdentification {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALLOW": .allow
            case "IGNORE": .ignore
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "ALLOW"
        case .ignore: "IGNORE"
        case .other(let value): value
        }
    }
}

extension Okta.DeviceContextProvider {
    public enum Key: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oktaVerify
        case chromeDeviceTrust
        case devicePostureIdp
        case other(String)
    }
}

extension Okta.DeviceContextProvider {
    public enum UserIdentification: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case ignore
        case other(String)
    }
}
