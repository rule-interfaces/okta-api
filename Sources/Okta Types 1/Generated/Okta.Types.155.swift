import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeviceProfile: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String
        public var platform: Okta.DeviceProfile.Platform
        public var registered: Bool
        @Named("diskEncryptionType")
        public var diskEncryptionType: Okta.DeviceProfile.DiskEncryptionType?
        public var imei: String?
        @Named("integrityJailbreak")
        public var integrityJailbreak: Bool?
        public var managed: Bool?
        public var manufacturer: String?
        public var meid: String?
        public var model: String?
        @Named("osVersion")
        public var osVersion: String?
        @Named("secureHardwarePresent")
        public var secureHardwarePresent: Bool?
        @Named("serialNumber")
        public var serialNumber: String?
        public var sid: String?
        @Named("tpmPublicKeyHash")
        public var tpmPublicKeyHash: String?
        public var udid: String?

        public init(
            displayName: String,
            platform: Okta.DeviceProfile.Platform,
            registered: Bool,
            diskEncryptionType: Okta.DeviceProfile.DiskEncryptionType? = nil,
            imei: String? = nil,
            integrityJailbreak: Bool? = nil,
            managed: Bool? = nil,
            manufacturer: String? = nil,
            meid: String? = nil,
            model: String? = nil,
            osVersion: String? = nil,
            secureHardwarePresent: Bool? = nil,
            serialNumber: String? = nil,
            sid: String? = nil,
            tpmPublicKeyHash: String? = nil,
            udid: String? = nil
        ) {
            self.displayName = displayName
            self.platform = platform
            self.registered = registered
            self.diskEncryptionType = diskEncryptionType
            self.imei = imei
            self.integrityJailbreak = integrityJailbreak
            self.managed = managed
            self.manufacturer = manufacturer
            self.meid = meid
            self.model = model
            self.osVersion = osVersion
            self.secureHardwarePresent = secureHardwarePresent
            self.serialNumber = serialNumber
            self.sid = sid
            self.tpmPublicKeyHash = tpmPublicKeyHash
            self.udid = udid
        }
    }
}

extension Okta.DeviceProfile.DiskEncryptionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALL_INTERNAL_VOLUMES": .allInternalVolumes
            case "FULL": .full
            case "NONE": .none
            case "SYSTEM_VOLUME": .systemVolume
            case "USER": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allInternalVolumes: "ALL_INTERNAL_VOLUMES"
        case .full: "FULL"
        case .none: "NONE"
        case .systemVolume: "SYSTEM_VOLUME"
        case .user: "USER"
        case .other(let value): value
        }
    }
}

extension Okta.DeviceProfile.Platform {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ANDROID": .android
            case "IOS": .ios
            case "MACOS": .macos
            case "WINDOWS": .windows
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .android: "ANDROID"
        case .ios: "IOS"
        case .macos: "MACOS"
        case .windows: "WINDOWS"
        case .other(let value): value
        }
    }
}

extension Okta.DeviceProfile {
    public enum DiskEncryptionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allInternalVolumes
        case full
        case none
        case systemVolume
        case user
        case other(String)
    }
}

extension Okta.DeviceProfile {
    public enum Platform: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case android
        case ios
        case macos
        case windows
        case other(String)
    }
}
