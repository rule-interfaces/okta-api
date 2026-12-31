import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DTCChromeOS: Hashable, Sendable, JSON.Coded {
        @Named("allowScreenLock")
        public var allowScreenLock: Bool?
        @Named("browserVersion")
        public var browserVersion: Okta.ChromeBrowserVersion?
        @Named("builtInDnsClientEnabled")
        public var builtInDnsClientEnabled: Bool?
        @Named("chromeRemoteDesktopAppBlocked")
        public var chromeRemoteDesktopAppBlocked: Bool?
        @Named("deviceEnrollmentDomain")
        public var deviceEnrollmentDomain: String?
        @Named("diskEncrypted")
        public var diskEncrypted: Bool?
        @Named("keyTrustLevel")
        public var keyTrustLevel: Okta.DTCChromeOS.KeyTrustLevel?
        @Named("managedDevice")
        public var managedDevice: Bool?
        @Named("osFirewall")
        public var osFirewall: Bool?
        @Named("osVersion")
        public var osVersion: Okta.OSVersionFourComponents?
        @Named("passwordProtectionWarningTrigger")
        public var passwordProtectionWarningTrigger: Okta.DTCChromeOS.PasswordProtectionWarningTrigger?
        @Named("realtimeUrlCheckMode")
        public var realtimeUrlCheckMode: Bool?
        @Named("safeBrowsingProtectionLevel")
        public var safeBrowsingProtectionLevel: Okta.DTCChromeOS.SafeBrowsingProtectionLevel?
        @Named("screenLockSecured")
        public var screenLockSecured: Bool?
        @Named("siteIsolationEnabled")
        public var siteIsolationEnabled: Bool?

        public init(
            allowScreenLock: Bool? = nil,
            browserVersion: Okta.ChromeBrowserVersion? = nil,
            builtInDnsClientEnabled: Bool? = nil,
            chromeRemoteDesktopAppBlocked: Bool? = nil,
            deviceEnrollmentDomain: String? = nil,
            diskEncrypted: Bool? = nil,
            keyTrustLevel: Okta.DTCChromeOS.KeyTrustLevel? = nil,
            managedDevice: Bool? = nil,
            osFirewall: Bool? = nil,
            osVersion: Okta.OSVersionFourComponents? = nil,
            passwordProtectionWarningTrigger: Okta.DTCChromeOS.PasswordProtectionWarningTrigger? = nil,
            realtimeUrlCheckMode: Bool? = nil,
            safeBrowsingProtectionLevel: Okta.DTCChromeOS.SafeBrowsingProtectionLevel? = nil,
            screenLockSecured: Bool? = nil,
            siteIsolationEnabled: Bool? = nil
        ) {
            self.allowScreenLock = allowScreenLock
            self.browserVersion = browserVersion
            self.builtInDnsClientEnabled = builtInDnsClientEnabled
            self.chromeRemoteDesktopAppBlocked = chromeRemoteDesktopAppBlocked
            self.deviceEnrollmentDomain = deviceEnrollmentDomain
            self.diskEncrypted = diskEncrypted
            self.keyTrustLevel = keyTrustLevel
            self.managedDevice = managedDevice
            self.osFirewall = osFirewall
            self.osVersion = osVersion
            self.passwordProtectionWarningTrigger = passwordProtectionWarningTrigger
            self.realtimeUrlCheckMode = realtimeUrlCheckMode
            self.safeBrowsingProtectionLevel = safeBrowsingProtectionLevel
            self.screenLockSecured = screenLockSecured
            self.siteIsolationEnabled = siteIsolationEnabled
        }
    }
}

extension Okta.DTCChromeOS.KeyTrustLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CHROME_OS_DEVELOPER_MODE": .chromeOsDeveloperMode
            case "CHROME_OS_VERIFIED_MODE": .chromeOsVerifiedMode
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .chromeOsDeveloperMode: "CHROME_OS_DEVELOPER_MODE"
        case .chromeOsVerifiedMode: "CHROME_OS_VERIFIED_MODE"
        case .other(let value): value
        }
    }
}

extension Okta.DTCChromeOS.PasswordProtectionWarningTrigger {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PASSWORD_PROTECTION_OFF": .passwordProtectionOff
            case "PASSWORD_REUSE": .passwordReuse
            case "PHISHING_REUSE": .phishingReuse
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .passwordProtectionOff: "PASSWORD_PROTECTION_OFF"
        case .passwordReuse: "PASSWORD_REUSE"
        case .phishingReuse: "PHISHING_REUSE"
        case .other(let value): value
        }
    }
}

extension Okta.DTCChromeOS.SafeBrowsingProtectionLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ENHANCED_PROTECTION": .enhancedProtection
            case "NO_SAFE_BROWSING": .noSafeBrowsing
            case "STANDARD_PROTECTION": .standardProtection
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enhancedProtection: "ENHANCED_PROTECTION"
        case .noSafeBrowsing: "NO_SAFE_BROWSING"
        case .standardProtection: "STANDARD_PROTECTION"
        case .other(let value): value
        }
    }
}

extension Okta.DTCChromeOS {
    public enum KeyTrustLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case chromeOsDeveloperMode
        case chromeOsVerifiedMode
        case other(String)
    }
}

extension Okta.DTCChromeOS {
    public enum PasswordProtectionWarningTrigger: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case passwordProtectionOff
        case passwordReuse
        case phishingReuse
        case other(String)
    }
}

extension Okta.DTCChromeOS {
    public enum SafeBrowsingProtectionLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enhancedProtection
        case noSafeBrowsing
        case standardProtection
        case other(String)
    }
}
