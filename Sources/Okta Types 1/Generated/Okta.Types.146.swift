import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DTCMacOS: Hashable, Sendable, JSON.Coded {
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
        public var keyTrustLevel: Okta.DTCMacOS.KeyTrustLevel?
        @Named("osFirewall")
        public var osFirewall: Bool?
        @Named("osVersion")
        public var osVersion: Okta.OSVersionThreeComponents?
        @Named("passwordProtectionWarningTrigger")
        public var passwordProtectionWarningTrigger: Okta.DTCMacOS.PasswordProtectionWarningTrigger?
        @Named("realtimeUrlCheckMode")
        public var realtimeUrlCheckMode: Bool?
        @Named("safeBrowsingProtectionLevel")
        public var safeBrowsingProtectionLevel: Okta.DTCMacOS.SafeBrowsingProtectionLevel?
        @Named("screenLockSecured")
        public var screenLockSecured: Bool?
        @Named("siteIsolationEnabled")
        public var siteIsolationEnabled: Bool?

        public init(
            browserVersion: Okta.ChromeBrowserVersion? = nil,
            builtInDnsClientEnabled: Bool? = nil,
            chromeRemoteDesktopAppBlocked: Bool? = nil,
            deviceEnrollmentDomain: String? = nil,
            diskEncrypted: Bool? = nil,
            keyTrustLevel: Okta.DTCMacOS.KeyTrustLevel? = nil,
            osFirewall: Bool? = nil,
            osVersion: Okta.OSVersionThreeComponents? = nil,
            passwordProtectionWarningTrigger: Okta.DTCMacOS.PasswordProtectionWarningTrigger? = nil,
            realtimeUrlCheckMode: Bool? = nil,
            safeBrowsingProtectionLevel: Okta.DTCMacOS.SafeBrowsingProtectionLevel? = nil,
            screenLockSecured: Bool? = nil,
            siteIsolationEnabled: Bool? = nil
        ) {
            self.browserVersion = browserVersion
            self.builtInDnsClientEnabled = builtInDnsClientEnabled
            self.chromeRemoteDesktopAppBlocked = chromeRemoteDesktopAppBlocked
            self.deviceEnrollmentDomain = deviceEnrollmentDomain
            self.diskEncrypted = diskEncrypted
            self.keyTrustLevel = keyTrustLevel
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

extension Okta.DTCMacOS.KeyTrustLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CHROME_BROWSER_HW_KEY": .chromeBrowserHwKey
            case "CHROME_BROWSER_OS_KEY": .chromeBrowserOsKey
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .chromeBrowserHwKey: "CHROME_BROWSER_HW_KEY"
        case .chromeBrowserOsKey: "CHROME_BROWSER_OS_KEY"
        case .other(let value): value
        }
    }
}

extension Okta.DTCMacOS.PasswordProtectionWarningTrigger {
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

extension Okta.DTCMacOS.SafeBrowsingProtectionLevel {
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

extension Okta.DTCMacOS {
    public enum KeyTrustLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case chromeBrowserHwKey
        case chromeBrowserOsKey
        case other(String)
    }
}

extension Okta.DTCMacOS {
    public enum PasswordProtectionWarningTrigger: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case passwordProtectionOff
        case passwordReuse
        case phishingReuse
        case other(String)
    }
}

extension Okta.DTCMacOS {
    public enum SafeBrowsingProtectionLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enhancedProtection
        case noSafeBrowsing
        case standardProtection
        case other(String)
    }
}
