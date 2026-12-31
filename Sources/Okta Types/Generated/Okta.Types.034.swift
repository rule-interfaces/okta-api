import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeviceUser: Hashable, Sendable, JSON.Coded {
        public var created: String?
        @Named("managementStatus")
        public var managementStatus: Okta.DeviceUser.ManagementStatus?
        @Named("screenLockType")
        public var screenLockType: Okta.DeviceUser.ScreenLockType?
        public var user: Okta.User?

        @inline(never)
        public init(created: String? = nil, managementStatus: Okta.DeviceUser.ManagementStatus? = nil, screenLockType: Okta.DeviceUser.ScreenLockType? = nil, user: Okta.User? = nil) {
            self.created = created
            self.managementStatus = managementStatus
            self.screenLockType = screenLockType
            self.user = user
        }
    }
}

extension Okta.DeviceUser.ManagementStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MANAGED": .managed
            case "NOT_MANAGED": .notManaged
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .managed: "MANAGED"
        case .notManaged: "NOT_MANAGED"
        case .other(let value): value
        }
    }
}

extension Okta.DeviceUser.ScreenLockType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NONE": .none
            case "PASSCODE": .passcode
            case "BIOMETRIC": .biometric
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "NONE"
        case .passcode: "PASSCODE"
        case .biometric: "BIOMETRIC"
        case .other(let value): value
        }
    }
}

extension Okta.DeviceUser {
    public enum ManagementStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case managed
        case notManaged
        case other(String)
    }
}

extension Okta.DeviceUser {
    public enum ScreenLockType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case passcode
        case biometric
        case other(String)
    }
}
