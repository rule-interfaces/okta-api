public import HTTP
public import HTTP_Router_Interface
public import Interface
public import Okta_Contracts_1
public import Okta_Contracts_2
public import Okta_Contracts_3
public import Okta_Contracts_4
public import Okta_Contracts_5
public import Okta_Contracts_6

extension OktaContracts.API.Api {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var agentPools: OktaContracts1.Api.V1.AgentPools { get }
            var apiTokens: OktaContracts1.Api.V1.ApiTokens { get }
            var apps: OktaContracts1.Api.V1.Apps { get }
            var authenticators: OktaContracts1.Api.V1.Authenticators { get }
            var authorizationServers: OktaContracts2.Api.V1.AuthorizationServers { get }
            var behaviors: OktaContracts2.Api.V1.Behaviors { get }
            var botProtection: OktaContracts2.Api.V1.BotProtection { get }
            var brands: OktaContracts2.Api.V1.Brands { get }
            var captchas: OktaContracts2.Api.V1.Captchas { get }
            var deviceAssurances: OktaContracts2.Api.V1.DeviceAssurances { get }
            var deviceIntegrations: OktaContracts2.Api.V1.DeviceIntegrations { get }
            var devicePostureChecks: OktaContracts2.Api.V1.DevicePostureChecks { get }
            var devices: OktaContracts3.Api.V1.Devices { get }
            var directories: OktaContracts3.Api.V1.Directories { get }
            var domains: OktaContracts3.Api.V1.Domains { get }
            var dr: OktaContracts3.Api.V1.Dr { get }
            var emailDomains: OktaContracts3.Api.V1.EmailDomains { get }
            var emailServers: OktaContracts3.Api.V1.EmailServers { get }
            var eventHooks: OktaContracts3.Api.V1.EventHooks { get }
            var features: OktaContracts3.Api.V1.Features { get }
            var firstPartyAppSettings: OktaContracts3.Api.V1.FirstPartyAppSettings { get }
            var groups: OktaContracts3.Api.V1.Groups { get }
            var hookKeys: OktaContracts3.Api.V1.HookKeys { get }
            var iam: OktaContracts3.Api.V1.Iam { get }
            var identitySources: OktaContracts3.Api.V1.IdentitySources { get }
            var idps: OktaContracts4.Api.V1.Idps { get }
            var inlineHooks: OktaContracts4.Api.V1.InlineHooks { get }
            var logStreams: OktaContracts4.Api.V1.LogStreams { get }
            var logs: OktaContracts4.Api.V1.Logs { get }
            var mappings: OktaContracts4.Api.V1.Mappings { get }
            var meta: OktaContracts4.Api.V1.Meta { get }
            var org: OktaContracts4.Api.V1.Org { get }
            var orgs: OktaContracts4.Api.V1.Orgs { get }
            var policies: OktaContracts4.Api.V1.Policies { get }
            var principalRateLimits: OktaContracts4.Api.V1.PrincipalRateLimits { get }
            var pushProviders: OktaContracts5.Api.V1.PushProviders { get }
            var rateLimitSettings: OktaContracts5.Api.V1.RateLimitSettings { get }
            var realmAssignments: OktaContracts5.Api.V1.RealmAssignments { get }
            var realms: OktaContracts5.Api.V1.Realms { get }
            var roles: OktaContracts5.Api.V1.Roles { get }
            var securityEventsProviders: OktaContracts5.Api.V1.SecurityEventsProviders { get }
            var sessions: OktaContracts5.Api.V1.Sessions { get }
            var ssf: OktaContracts5.Api.V1.Ssf { get }
            var telephonyProviders: OktaContracts5.Api.V1.TelephonyProviders { get }
            var templates: OktaContracts5.Api.V1.Templates { get }
            var threats: OktaContracts5.Api.V1.Threats { get }
            var trustedOrigins: OktaContracts5.Api.V1.TrustedOrigins { get }
            var users: OktaContracts5.Api.V1.Users { get }
            var zones: OktaContracts6.Api.V1.Zones { get }
        }
    }
}

extension OktaContracts.API.Api.V1: HTTP.Interface {}

extension OktaContracts.API.Api.V1 {
    public typealias AgentPools = OktaContracts1.Api.V1.AgentPools
}

extension OktaContracts.API.Api.V1 {
    public typealias ApiTokens = OktaContracts1.Api.V1.ApiTokens
}

extension OktaContracts.API.Api.V1 {
    public typealias Apps = OktaContracts1.Api.V1.Apps
}

extension OktaContracts.API.Api.V1 {
    public typealias Authenticators = OktaContracts1.Api.V1.Authenticators
}

extension OktaContracts.API.Api.V1 {
    public typealias AuthorizationServers = OktaContracts2.Api.V1.AuthorizationServers
}

extension OktaContracts.API.Api.V1 {
    public typealias Behaviors = OktaContracts2.Api.V1.Behaviors
}

extension OktaContracts.API.Api.V1 {
    public typealias BotProtection = OktaContracts2.Api.V1.BotProtection
}

extension OktaContracts.API.Api.V1 {
    public typealias Brands = OktaContracts2.Api.V1.Brands
}

extension OktaContracts.API.Api.V1 {
    public typealias Captchas = OktaContracts2.Api.V1.Captchas
}

extension OktaContracts.API.Api.V1 {
    public typealias DeviceAssurances = OktaContracts2.Api.V1.DeviceAssurances
}

extension OktaContracts.API.Api.V1 {
    public typealias DeviceIntegrations = OktaContracts2.Api.V1.DeviceIntegrations
}

extension OktaContracts.API.Api.V1 {
    public typealias DevicePostureChecks = OktaContracts2.Api.V1.DevicePostureChecks
}

extension OktaContracts.API.Api.V1 {
    public typealias Devices = OktaContracts3.Api.V1.Devices
}

extension OktaContracts.API.Api.V1 {
    public typealias Directories = OktaContracts3.Api.V1.Directories
}

extension OktaContracts.API.Api.V1 {
    public typealias Domains = OktaContracts3.Api.V1.Domains
}

extension OktaContracts.API.Api.V1 {
    public typealias Dr = OktaContracts3.Api.V1.Dr
}

extension OktaContracts.API.Api.V1 {
    public typealias EmailDomains = OktaContracts3.Api.V1.EmailDomains
}

extension OktaContracts.API.Api.V1 {
    public typealias EmailServers = OktaContracts3.Api.V1.EmailServers
}

extension OktaContracts.API.Api.V1 {
    public typealias EventHooks = OktaContracts3.Api.V1.EventHooks
}

extension OktaContracts.API.Api.V1 {
    public typealias Features = OktaContracts3.Api.V1.Features
}

extension OktaContracts.API.Api.V1 {
    public typealias FirstPartyAppSettings = OktaContracts3.Api.V1.FirstPartyAppSettings
}

extension OktaContracts.API.Api.V1 {
    public typealias Groups = OktaContracts3.Api.V1.Groups
}

extension OktaContracts.API.Api.V1 {
    public typealias HookKeys = OktaContracts3.Api.V1.HookKeys
}

extension OktaContracts.API.Api.V1 {
    public typealias Iam = OktaContracts3.Api.V1.Iam
}

extension OktaContracts.API.Api.V1 {
    public typealias IdentitySources = OktaContracts3.Api.V1.IdentitySources
}

extension OktaContracts.API.Api.V1 {
    public typealias Idps = OktaContracts4.Api.V1.Idps
}

extension OktaContracts.API.Api.V1 {
    public typealias InlineHooks = OktaContracts4.Api.V1.InlineHooks
}

extension OktaContracts.API.Api.V1 {
    public typealias LogStreams = OktaContracts4.Api.V1.LogStreams
}

extension OktaContracts.API.Api.V1 {
    public typealias Logs = OktaContracts4.Api.V1.Logs
}

extension OktaContracts.API.Api.V1 {
    public typealias Mappings = OktaContracts4.Api.V1.Mappings
}

extension OktaContracts.API.Api.V1 {
    public typealias Meta = OktaContracts4.Api.V1.Meta
}

extension OktaContracts.API.Api.V1 {
    public typealias Org = OktaContracts4.Api.V1.Org
}

extension OktaContracts.API.Api.V1 {
    public typealias Orgs = OktaContracts4.Api.V1.Orgs
}

extension OktaContracts.API.Api.V1 {
    public typealias Policies = OktaContracts4.Api.V1.Policies
}

extension OktaContracts.API.Api.V1 {
    public typealias PrincipalRateLimits = OktaContracts4.Api.V1.PrincipalRateLimits
}

extension OktaContracts.API.Api.V1 {
    public typealias PushProviders = OktaContracts5.Api.V1.PushProviders
}

extension OktaContracts.API.Api.V1 {
    public typealias RateLimitSettings = OktaContracts5.Api.V1.RateLimitSettings
}

extension OktaContracts.API.Api.V1 {
    public typealias RealmAssignments = OktaContracts5.Api.V1.RealmAssignments
}

extension OktaContracts.API.Api.V1 {
    public typealias Realms = OktaContracts5.Api.V1.Realms
}

extension OktaContracts.API.Api.V1 {
    public typealias Roles = OktaContracts5.Api.V1.Roles
}

extension OktaContracts.API.Api.V1 {
    public typealias SecurityEventsProviders = OktaContracts5.Api.V1.SecurityEventsProviders
}

extension OktaContracts.API.Api.V1 {
    public typealias Sessions = OktaContracts5.Api.V1.Sessions
}

extension OktaContracts.API.Api.V1 {
    public typealias Ssf = OktaContracts5.Api.V1.Ssf
}

extension OktaContracts.API.Api.V1 {
    public typealias TelephonyProviders = OktaContracts5.Api.V1.TelephonyProviders
}

extension OktaContracts.API.Api.V1 {
    public typealias Templates = OktaContracts5.Api.V1.Templates
}

extension OktaContracts.API.Api.V1 {
    public typealias Threats = OktaContracts5.Api.V1.Threats
}

extension OktaContracts.API.Api.V1 {
    public typealias TrustedOrigins = OktaContracts5.Api.V1.TrustedOrigins
}

extension OktaContracts.API.Api.V1 {
    public typealias Users = OktaContracts5.Api.V1.Users
}

extension OktaContracts.API.Api.V1 {
    public typealias Zones = OktaContracts6.Api.V1.Zones
}
