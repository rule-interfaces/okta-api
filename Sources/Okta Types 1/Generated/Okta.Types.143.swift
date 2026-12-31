import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DTCWindows: Hashable, Sendable, JSON.Coded {
        @Named("antivirusEnabled")
        public var antivirusEnabled: Bool?
        @Named("browserVersion")
        public var browserVersion: Okta.ChromeBrowserVersion?
        @Named("builtInDnsClientEnabled")
        public var builtInDnsClientEnabled: Bool?
        @Named("chromeRemoteDesktopAppBlocked")
        public var chromeRemoteDesktopAppBlocked: Bool?
        @Named("crowdStrikeAgentId")
        public var crowdStrikeAgentId: String?
        @Named("crowdStrikeCustomerId")
        public var crowdStrikeCustomerId: String?
        @Named("deviceEnrollmentDomain")
        public var deviceEnrollmentDomain: String?
        @Named("diskEncrypted")
        public var diskEncrypted: Bool?
        @Named("keyTrustLevel")
        public var keyTrustLevel: Okta.DTCWindows.KeyTrustLevel?
        @Named("osFirewall")
        public var osFirewall: Bool?
        @Named("osVersion")
        public var osVersion: Okta.OSVersionFourComponents?
        @Named("passwordProtectionWarningTrigger")
        public var passwordProtectionWarningTrigger: Okta.DTCWindows.PasswordProtectionWarningTrigger?
        @Named("realtimeUrlCheckMode")
        public var realtimeUrlCheckMode: Bool?
        @Named("safeBrowsingProtectionLevel")
        public var safeBrowsingProtectionLevel: Okta.DTCWindows.SafeBrowsingProtectionLevel?
        @Named("screenLockSecured")
        public var screenLockSecured: Bool?
        @Named("secureBootEnabled")
        public var secureBootEnabled: Bool?
        @Named("siteIsolationEnabled")
        public var siteIsolationEnabled: Bool?
        @Named("thirdPartyBlockingEnabled")
        public var thirdPartyBlockingEnabled: Bool?
        @Named("windowsMachineDomain")
        public var windowsMachineDomain: String?
        @Named("windowsUserDomain")
        public var windowsUserDomain: String?

        public init(
            antivirusEnabled: Bool? = nil,
            browserVersion: Okta.ChromeBrowserVersion? = nil,
            builtInDnsClientEnabled: Bool? = nil,
            chromeRemoteDesktopAppBlocked: Bool? = nil,
            crowdStrikeAgentId: String? = nil,
            crowdStrikeCustomerId: String? = nil,
            deviceEnrollmentDomain: String? = nil,
            diskEncrypted: Bool? = nil,
            keyTrustLevel: Okta.DTCWindows.KeyTrustLevel? = nil,
            osFirewall: Bool? = nil,
            osVersion: Okta.OSVersionFourComponents? = nil,
            passwordProtectionWarningTrigger: Okta.DTCWindows.PasswordProtectionWarningTrigger? = nil,
            realtimeUrlCheckMode: Bool? = nil,
            safeBrowsingProtectionLevel: Okta.DTCWindows.SafeBrowsingProtectionLevel? = nil,
            screenLockSecured: Bool? = nil,
            secureBootEnabled: Bool? = nil,
            siteIsolationEnabled: Bool? = nil,
            thirdPartyBlockingEnabled: Bool? = nil,
            windowsMachineDomain: String? = nil,
            windowsUserDomain: String? = nil
        ) {
            self.antivirusEnabled = antivirusEnabled
            self.browserVersion = browserVersion
            self.builtInDnsClientEnabled = builtInDnsClientEnabled
            self.chromeRemoteDesktopAppBlocked = chromeRemoteDesktopAppBlocked
            self.crowdStrikeAgentId = crowdStrikeAgentId
            self.crowdStrikeCustomerId = crowdStrikeCustomerId
            self.deviceEnrollmentDomain = deviceEnrollmentDomain
            self.diskEncrypted = diskEncrypted
            self.keyTrustLevel = keyTrustLevel
            self.osFirewall = osFirewall
            self.osVersion = osVersion
            self.passwordProtectionWarningTrigger = passwordProtectionWarningTrigger
            self.realtimeUrlCheckMode = realtimeUrlCheckMode
            self.safeBrowsingProtectionLevel = safeBrowsingProtectionLevel
            self.screenLockSecured = screenLockSecured
            self.secureBootEnabled = secureBootEnabled
            self.siteIsolationEnabled = siteIsolationEnabled
            self.thirdPartyBlockingEnabled = thirdPartyBlockingEnabled
            self.windowsMachineDomain = windowsMachineDomain
            self.windowsUserDomain = windowsUserDomain
        }
    }
}

extension Okta.DTCWindows.KeyTrustLevel {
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

extension Okta.DTCWindows.PasswordProtectionWarningTrigger {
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

extension Okta.DTCWindows.SafeBrowsingProtectionLevel {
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

extension Okta.DTCWindows {
    public enum KeyTrustLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case chromeBrowserHwKey
        case chromeBrowserOsKey
        case other(String)
    }
}

extension Okta.DTCWindows {
    public enum PasswordProtectionWarningTrigger: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case passwordProtectionOff
        case passwordReuse
        case phishingReuse
        case other(String)
    }
}

extension Okta.DTCWindows {
    public enum SafeBrowsingProtectionLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enhancedProtection
        case noSafeBrowsing
        case standardProtection
        case other(String)
    }
}
