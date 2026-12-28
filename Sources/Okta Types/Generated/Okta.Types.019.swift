public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurePasswordStoreApplication: Hashable, Sendable, JSON.Coded {
        public var label: String
        @Named("signOnMode")
        public var signOnMode: Okta.SecurePasswordStoreApplication.SignOnMode
        public let name: Okta.SecurePasswordStoreApplication.Name
        public var settings: Okta.SecurePasswordStoreApplicationSettings
        public var accessibility: Okta.ApplicationAccessibility?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("expressConfiguration")
        public var expressConfiguration: Okta.ApplicationExpressConfiguration?
        public var features: [Okta.SecurePasswordStoreApplication.Features]?
        public var id: String?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var licensing: Okta.ApplicationLicensing?
        public var orn: String?
        public var profile: JSON?
        public var status: Okta.SecurePasswordStoreApplication.Status?
        @Named("universalLogout")
        public var universalLogout: Okta.ApplicationUniversalLogout?
        public var visibility: Okta.ApplicationVisibility?
        @Named("_embedded")
        public var embedded: Okta.SecurePasswordStoreApplication.Embedded?
        @Named("_links")
        public var links: Okta.ApplicationLinks?
        public var credentials: Okta.SchemeApplicationCredentials?

        @inline(never)
        public init(
            label: String,
            signOnMode: Okta.SecurePasswordStoreApplication.SignOnMode,
            settings: Okta.SecurePasswordStoreApplicationSettings,
            accessibility: Okta.ApplicationAccessibility? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            expressConfiguration: Okta.ApplicationExpressConfiguration? = nil,
            features: [Okta.SecurePasswordStoreApplication.Features]? = nil,
            id: String? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            licensing: Okta.ApplicationLicensing? = nil,
            orn: String? = nil,
            profile: JSON? = nil,
            status: Okta.SecurePasswordStoreApplication.Status? = nil,
            universalLogout: Okta.ApplicationUniversalLogout? = nil,
            visibility: Okta.ApplicationVisibility? = nil,
            embedded: Okta.SecurePasswordStoreApplication.Embedded? = nil,
            links: Okta.ApplicationLinks? = nil,
            credentials: Okta.SchemeApplicationCredentials? = nil
        ) {
            self.label = label
            self.signOnMode = signOnMode
            self.settings = settings
            self.accessibility = accessibility
            self.created = created
            self.expressConfiguration = expressConfiguration
            self.features = features
            self.id = id
            self.lastUpdated = lastUpdated
            self.licensing = licensing
            self.orn = orn
            self.profile = profile
            self.status = status
            self.universalLogout = universalLogout
            self.visibility = visibility
            self.embedded = embedded
            self.links = links
            self.credentials = credentials
            self.name = .templateSps
        }

        private init(
            label: String,
            signOnMode: Okta.SecurePasswordStoreApplication.SignOnMode,
            name: Okta.SecurePasswordStoreApplication.Name,
            settings: Okta.SecurePasswordStoreApplicationSettings,
            accessibility: Okta.ApplicationAccessibility?,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            expressConfiguration: Okta.ApplicationExpressConfiguration?,
            features: [Okta.SecurePasswordStoreApplication.Features]?,
            id: String?,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            licensing: Okta.ApplicationLicensing?,
            orn: String?,
            profile: JSON?,
            status: Okta.SecurePasswordStoreApplication.Status?,
            universalLogout: Okta.ApplicationUniversalLogout?,
            visibility: Okta.ApplicationVisibility?,
            embedded: Okta.SecurePasswordStoreApplication.Embedded?,
            links: Okta.ApplicationLinks?,
            credentials: Okta.SchemeApplicationCredentials?
        ) {
            self.label = label
            self.signOnMode = signOnMode
            self.name = name
            self.settings = settings
            self.accessibility = accessibility
            self.created = created
            self.expressConfiguration = expressConfiguration
            self.features = features
            self.id = id
            self.lastUpdated = lastUpdated
            self.licensing = licensing
            self.orn = orn
            self.profile = profile
            self.status = status
            self.universalLogout = universalLogout
            self.visibility = visibility
            self.embedded = embedded
            self.links = links
            self.credentials = credentials
        }
    }
}

extension Okta.SecurePasswordStoreApplication.Features {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GROUP_PUSH": .groupPush
            case "IMPORT_NEW_USERS": .importNewUsers
            case "IMPORT_PROFILE_UPDATES": .importProfileUpdates
            case "IMPORT_USER_SCHEMA": .importUserSchema
            case "PROFILE_MASTERING": .profileMastering
            case "PUSH_NEW_USERS": .pushNewUsers
            case "PUSH_PASSWORD_UPDATES": .pushPasswordUpdates
            case "PUSH_PROFILE_UPDATES": .pushProfileUpdates
            case "PUSH_USER_DEACTIVATION": .pushUserDeactivation
            case "REACTIVATE_USERS": .reactivateUsers
            case "OUTBOUND_DEL_AUTH": .outboundDelAuth
            case "DESKTOP_SSO": .desktopSso
            case "FEDERATED_PROFILE": .federatedProfile
            case "SUPPRESS_ACTIVATION_EMAIL": .suppressActivationEmail
            case "PUSH_PENDING_USERS": .pushPendingUsers
            case "MFA": .mfa
            case "UPDATE_EXISTING_USERNAME": .updateExistingUsername
            case "EXCLUDE_USERNAME_UPDATE_ON_PROFILE_PUSH": .excludeUsernameUpdateOnProfilePush
            case "EXCHANGE_ACTIVE_SYNC": .exchangeActiveSync
            case "IMPORT_SYNC": .importSync
            case "IMPORT_SYNC_CONTACTS": .importSyncContacts
            case "DEVICE_COMPLIANCE": .deviceCompliance
            case "VPN_CONFIG": .vpnConfig
            case "IMPORT_SCHEMA_ENUM_VALUES": .importSchemaEnumValues
            case "SCIM_PROVISIONING": .scimProvisioning
            case "DEVICE_FILTER_IN_SIGN_ON_RULES": .deviceFilterInSignOnRules
            case "PROFILE_TEMPLATE_UPGRADE": .profileTemplateUpgrade
            case "DEFAULT_PUSH_STATUS_TO_PUSH": .defaultPushStatusToPush
            case "REAL_TIME_SYNC": .realTimeSync
            case "SSO": .sso
            case "AUTHN_CONTEXT": .authnContext
            case "JIT_PROVISIONING": .jitProvisioning
            case "GROUP_SYNC": .groupSync
            case "OPP_SCIM_INCREMENTAL_IMPORTS": .oppScimIncrementalImports
            case "IN_MEMORY_APP_USER": .inMemoryAppUser
            case "LOG_STREAMING": .logStreaming
            case "OAUTH_INTEGRATION": .oauthIntegration
            case "IDP": .idp
            case "PUSH_NEW_USERS_WITHOUT_PASSWORD": .pushNewUsersWithoutPassword
            case "SKYHOOK_SERVICE": .skyhookService
            case "ENTITLEMENT_MANAGEMENT": .entitlementManagement
            case "PUSH_NEW_USERS_WITH_HASHED_PASSWORD": .pushNewUsersWithHashedPassword
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .groupPush: "GROUP_PUSH"
        case .importNewUsers: "IMPORT_NEW_USERS"
        case .importProfileUpdates: "IMPORT_PROFILE_UPDATES"
        case .importUserSchema: "IMPORT_USER_SCHEMA"
        case .profileMastering: "PROFILE_MASTERING"
        case .pushNewUsers: "PUSH_NEW_USERS"
        case .pushPasswordUpdates: "PUSH_PASSWORD_UPDATES"
        case .pushProfileUpdates: "PUSH_PROFILE_UPDATES"
        case .pushUserDeactivation: "PUSH_USER_DEACTIVATION"
        case .reactivateUsers: "REACTIVATE_USERS"
        case .outboundDelAuth: "OUTBOUND_DEL_AUTH"
        case .desktopSso: "DESKTOP_SSO"
        case .federatedProfile: "FEDERATED_PROFILE"
        case .suppressActivationEmail: "SUPPRESS_ACTIVATION_EMAIL"
        case .pushPendingUsers: "PUSH_PENDING_USERS"
        case .mfa: "MFA"
        case .updateExistingUsername: "UPDATE_EXISTING_USERNAME"
        case .excludeUsernameUpdateOnProfilePush: "EXCLUDE_USERNAME_UPDATE_ON_PROFILE_PUSH"
        case .exchangeActiveSync: "EXCHANGE_ACTIVE_SYNC"
        case .importSync: "IMPORT_SYNC"
        case .importSyncContacts: "IMPORT_SYNC_CONTACTS"
        case .deviceCompliance: "DEVICE_COMPLIANCE"
        case .vpnConfig: "VPN_CONFIG"
        case .importSchemaEnumValues: "IMPORT_SCHEMA_ENUM_VALUES"
        case .scimProvisioning: "SCIM_PROVISIONING"
        case .deviceFilterInSignOnRules: "DEVICE_FILTER_IN_SIGN_ON_RULES"
        case .profileTemplateUpgrade: "PROFILE_TEMPLATE_UPGRADE"
        case .defaultPushStatusToPush: "DEFAULT_PUSH_STATUS_TO_PUSH"
        case .realTimeSync: "REAL_TIME_SYNC"
        case .sso: "SSO"
        case .authnContext: "AUTHN_CONTEXT"
        case .jitProvisioning: "JIT_PROVISIONING"
        case .groupSync: "GROUP_SYNC"
        case .oppScimIncrementalImports: "OPP_SCIM_INCREMENTAL_IMPORTS"
        case .inMemoryAppUser: "IN_MEMORY_APP_USER"
        case .logStreaming: "LOG_STREAMING"
        case .oauthIntegration: "OAUTH_INTEGRATION"
        case .idp: "IDP"
        case .pushNewUsersWithoutPassword: "PUSH_NEW_USERS_WITHOUT_PASSWORD"
        case .skyhookService: "SKYHOOK_SERVICE"
        case .entitlementManagement: "ENTITLEMENT_MANAGEMENT"
        case .pushNewUsersWithHashedPassword: "PUSH_NEW_USERS_WITH_HASHED_PASSWORD"
        case .other(let value): value
        }
    }
}

extension Okta.SecurePasswordStoreApplication.SignOnMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AUTO_LOGIN": .autoLogin
            case "BASIC_AUTH": .basicAuth
            case "BOOKMARK": .bookmark
            case "BROWSER_PLUGIN": .browserPlugin
            case "OPENID_CONNECT": .openidConnect
            case "SAML_1_1": .saml11
            case "SAML_2_0": .saml20
            case "SECURE_PASSWORD_STORE": .securePasswordStore
            case "WS_FEDERATION": .wsFederation
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .autoLogin: "AUTO_LOGIN"
        case .basicAuth: "BASIC_AUTH"
        case .bookmark: "BOOKMARK"
        case .browserPlugin: "BROWSER_PLUGIN"
        case .openidConnect: "OPENID_CONNECT"
        case .saml11: "SAML_1_1"
        case .saml20: "SAML_2_0"
        case .securePasswordStore: "SECURE_PASSWORD_STORE"
        case .wsFederation: "WS_FEDERATION"
        case .other(let value): value
        }
    }
}

extension Okta.SecurePasswordStoreApplication.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "DELETED": .deleted
            case "INACTIVE": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .deleted: "DELETED"
        case .inactive: "INACTIVE"
        case .other(let value): value
        }
    }
}

extension Okta.SecurePasswordStoreApplication.Name {
    public var description: String { rawValue }
}

extension Okta.SecurePasswordStoreApplication {
    public enum Features: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case groupPush
        case importNewUsers
        case importProfileUpdates
        case importUserSchema
        case profileMastering
        case pushNewUsers
        case pushPasswordUpdates
        case pushProfileUpdates
        case pushUserDeactivation
        case reactivateUsers
        case outboundDelAuth
        case desktopSso
        case federatedProfile
        case suppressActivationEmail
        case pushPendingUsers
        case mfa
        case updateExistingUsername
        case excludeUsernameUpdateOnProfilePush
        case exchangeActiveSync
        case importSync
        case importSyncContacts
        case deviceCompliance
        case vpnConfig
        case importSchemaEnumValues
        case scimProvisioning
        case deviceFilterInSignOnRules
        case profileTemplateUpgrade
        case defaultPushStatusToPush
        case realTimeSync
        case sso
        case authnContext
        case jitProvisioning
        case groupSync
        case oppScimIncrementalImports
        case inMemoryAppUser
        case logStreaming
        case oauthIntegration
        case idp
        case pushNewUsersWithoutPassword
        case skyhookService
        case entitlementManagement
        case pushNewUsersWithHashedPassword
        case other(String)
    }
}

extension Okta.SecurePasswordStoreApplication {
    public enum SignOnMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case autoLogin
        case basicAuth
        case bookmark
        case browserPlugin
        case openidConnect
        case saml11
        case saml20
        case securePasswordStore
        case wsFederation
        case other(String)
    }
}

extension Okta.SecurePasswordStoreApplication {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case deleted
        case inactive
        case other(String)
    }
}

extension Okta.SecurePasswordStoreApplication {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Embedded: Hashable, Sendable, JSON.Coded {
        public var user: [String: JSON]?

        public init(user: [String: JSON]? = nil) {
            self.user = user
        }
    }
}

extension Okta.SecurePasswordStoreApplication {
    public enum Name: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case templateSps = "template_sps"
    }
}
