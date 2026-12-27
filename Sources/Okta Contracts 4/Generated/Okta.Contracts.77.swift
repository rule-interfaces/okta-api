import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Okta_Types
public import Okta_Types_2

extension OktaContracts4.Api.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Policies: Policies.Interface, Sendable {
        public protocol Interface {
            var simulate: OktaContracts4.Api.V1.Policies.Simulate { get }
            var app: OktaContracts4.Api.V1.Policies.App { get }
            var lifecycle: OktaContracts4.Api.V1.Policies.Lifecycle { get }
            var mappings: OktaContracts4.Api.V1.Policies.Mappings { get }
            var rules: OktaContracts4.Api.V1.Policies.Rules { get }
            func list(_ query: OktaContracts4.Api.V1.Policies.Request.ListQuery) async throws(Okta.Failure) -> [OktaContracts4.Api.V1.Policies.Reply.List]
            func create(
                _ query: OktaContracts4.Api.V1.Policies.Request.CreateQuery,
                _ request: OktaContracts4.Api.V1.Policies.Request.CreateBody
            ) async throws(Okta.Failure) -> OktaContracts4.Api.V1.Policies.Reply.Create
            func get(policyId: String, _ query: OktaContracts4.Api.V1.Policies.Request.GetQuery) async throws(Okta.Failure) -> OktaContracts4.Api.V1.Policies.Reply.Get
            func replace(policyId: String, _ request: OktaContracts4.Api.V1.Policies.Request.ReplaceBody) async throws(Okta.Failure) -> OktaContracts4.Api.V1.Policies.Reply.Replace
            func delete(policyId: String) async throws(Okta.Failure)
            func clone(policyId: String) async throws(Okta.Failure) -> OktaContracts4.Api.V1.Policies.Reply.Clone
        }
    }
}

extension OktaContracts4.Api.V1.Policies: HTTP.Interface {}

extension OktaContracts4.Api.V1.Policies.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/policies"
        HTTP.Query.form(OktaContracts4.Api.V1.Policies.Request.ListQuery.self)
    }
}

extension OktaContracts4.Api.V1.Policies.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/policies"
        HTTP.Query.form(OktaContracts4.Api.V1.Policies.Request.CreateQuery.self)
        HTTP.Body.json(OktaContracts4.Api.V1.Policies.Request.CreateBody.self)
    }
}

extension OktaContracts4.Api.V1.Policies.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/policies"
        \.policyId
        HTTP.Query.form(OktaContracts4.Api.V1.Policies.Request.GetQuery.self)
    }
}

extension OktaContracts4.Api.V1.Policies.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/policies"
        \.policyId
        HTTP.Body.json(OktaContracts4.Api.V1.Policies.Request.ReplaceBody.self)
    }
}

extension OktaContracts4.Api.V1.Policies.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/policies"
        \.policyId
    }
}

extension OktaContracts4.Api.V1.Policies.Clone: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/policies"
        \.policyId
        "clone"
    }
}

extension OktaContracts4.Api.V1.Policies {
    public enum Request {}
}

extension OktaContracts4.Api.V1.Policies.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var type: OktaContracts4.Api.V1.Policies.Request.ListQuery.TypeValue
        public var status: String?
        public var q: String?
        public var expand: String?
        @Named("sortBy")
        public var sortBy: String?
        public var limit: String?
        @Named("resourceId")
        public var resourceId: String?
        public var after: String?

        public init(
            type: OktaContracts4.Api.V1.Policies.Request.ListQuery.TypeValue,
            status: String? = nil,
            q: String? = nil,
            expand: String? = nil,
            sortBy: String? = nil,
            limit: String? = nil,
            resourceId: String? = nil,
            after: String? = nil
        ) {
            self.type = type
            self.status = status
            self.q = q
            self.expand = expand
            self.sortBy = sortBy
            self.limit = limit
            self.resourceId = resourceId
            self.after = after
        }
    }
}

extension OktaContracts4.Api.V1.Policies.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var activate: Bool?

        public init(activate: Bool? = nil) {
            self.activate = activate
        }
    }
}

extension OktaContracts4.Api.V1.Policies.Request {
    public enum CreateBody: Hashable, Sendable, JSON.Coded {
        indirect case accessPolicy(Okta.AccessPolicy)
        indirect case authenticatorEnrollmentPolicy(Okta.AuthenticatorEnrollmentPolicy)
        indirect case oktaSignOnPolicy(Okta.OktaSignOnPolicy)
        indirect case passwordPolicy(Okta.PasswordPolicy)
        indirect case profileEnrollmentPolicy(Okta.ProfileEnrollmentPolicy)
        indirect case deviceSignalCollectionPolicy(Okta.DeviceSignalCollectionPolicy)
        case other(JSON)
    }
}

extension OktaContracts4.Api.V1.Policies.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var expand: String?

        public init(expand: String? = nil) {
            self.expand = expand
        }
    }
}

extension OktaContracts4.Api.V1.Policies.Request {
    public enum ReplaceBody: Hashable, Sendable, JSON.Coded {
        indirect case accessPolicy(Okta.AccessPolicy)
        indirect case authenticatorEnrollmentPolicy(Okta.AuthenticatorEnrollmentPolicy)
        indirect case oktaSignOnPolicy(Okta.OktaSignOnPolicy)
        indirect case passwordPolicy(Okta.PasswordPolicy)
        indirect case profileEnrollmentPolicy(Okta.ProfileEnrollmentPolicy)
        indirect case deviceSignalCollectionPolicy(Okta.DeviceSignalCollectionPolicy)
        case other(JSON)
    }
}

extension OktaContracts4.Api.V1.Policies {
    public enum Reply {}
}

extension OktaContracts4.Api.V1.Policies.Reply {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case accessPolicy(Okta.AccessPolicy)
        indirect case idpDiscoveryPolicy(Okta.IdpDiscoveryPolicy)
        indirect case authenticatorEnrollmentPolicy(Okta.AuthenticatorEnrollmentPolicy)
        indirect case oktaSignOnPolicy(Okta.OktaSignOnPolicy)
        indirect case passwordPolicy(Okta.PasswordPolicy)
        indirect case profileEnrollmentPolicy(Okta.ProfileEnrollmentPolicy)
        indirect case postAuthSessionPolicy(Okta.PostAuthSessionPolicy)
        indirect case entityRiskPolicy(Okta.EntityRiskPolicy)
        indirect case sessionViolationDetectionPolicy(Okta.SessionViolationDetectionPolicy)
        indirect case deviceSignalCollectionPolicy(Okta.DeviceSignalCollectionPolicy)
        indirect case clientUpdatePolicy(Okta.ClientUpdatePolicy)
        indirect case identityClaimSourcingPolicy(Okta.IdentityClaimSourcingPolicy)
        case other(JSON)
    }
}

extension OktaContracts4.Api.V1.Policies.Reply {
    public enum Create: Hashable, Sendable, JSON.Coded {
        indirect case accessPolicy(Okta.AccessPolicy)
        indirect case authenticatorEnrollmentPolicy(Okta.AuthenticatorEnrollmentPolicy)
        indirect case oktaSignOnPolicy(Okta.OktaSignOnPolicy)
        indirect case passwordPolicy(Okta.PasswordPolicy)
        indirect case profileEnrollmentPolicy(Okta.ProfileEnrollmentPolicy)
        indirect case deviceSignalCollectionPolicy(Okta.DeviceSignalCollectionPolicy)
        case other(JSON)
    }
}

extension OktaContracts4.Api.V1.Policies.Reply {
    public enum Get: Hashable, Sendable, JSON.Coded {
        indirect case accessPolicy(Okta.AccessPolicy)
        indirect case idpDiscoveryPolicy(Okta.IdpDiscoveryPolicy)
        indirect case authenticatorEnrollmentPolicy(Okta.AuthenticatorEnrollmentPolicy)
        indirect case oktaSignOnPolicy(Okta.OktaSignOnPolicy)
        indirect case passwordPolicy(Okta.PasswordPolicy)
        indirect case profileEnrollmentPolicy(Okta.ProfileEnrollmentPolicy)
        indirect case postAuthSessionPolicy(Okta.PostAuthSessionPolicy)
        indirect case entityRiskPolicy(Okta.EntityRiskPolicy)
        indirect case sessionViolationDetectionPolicy(Okta.SessionViolationDetectionPolicy)
        indirect case deviceSignalCollectionPolicy(Okta.DeviceSignalCollectionPolicy)
        indirect case clientUpdatePolicy(Okta.ClientUpdatePolicy)
        indirect case identityClaimSourcingPolicy(Okta.IdentityClaimSourcingPolicy)
        case other(JSON)
    }
}

extension OktaContracts4.Api.V1.Policies.Reply {
    public enum Replace: Hashable, Sendable, JSON.Coded {
        indirect case accessPolicy(Okta.AccessPolicy)
        indirect case idpDiscoveryPolicy(Okta.IdpDiscoveryPolicy)
        indirect case authenticatorEnrollmentPolicy(Okta.AuthenticatorEnrollmentPolicy)
        indirect case oktaSignOnPolicy(Okta.OktaSignOnPolicy)
        indirect case passwordPolicy(Okta.PasswordPolicy)
        indirect case profileEnrollmentPolicy(Okta.ProfileEnrollmentPolicy)
        indirect case postAuthSessionPolicy(Okta.PostAuthSessionPolicy)
        indirect case entityRiskPolicy(Okta.EntityRiskPolicy)
        indirect case sessionViolationDetectionPolicy(Okta.SessionViolationDetectionPolicy)
        indirect case deviceSignalCollectionPolicy(Okta.DeviceSignalCollectionPolicy)
        indirect case clientUpdatePolicy(Okta.ClientUpdatePolicy)
        indirect case identityClaimSourcingPolicy(Okta.IdentityClaimSourcingPolicy)
        case other(JSON)
    }
}

extension OktaContracts4.Api.V1.Policies.Reply {
    public enum Clone: Hashable, Sendable, JSON.Coded {
        indirect case accessPolicy(Okta.AccessPolicy)
        indirect case idpDiscoveryPolicy(Okta.IdpDiscoveryPolicy)
        indirect case authenticatorEnrollmentPolicy(Okta.AuthenticatorEnrollmentPolicy)
        indirect case oktaSignOnPolicy(Okta.OktaSignOnPolicy)
        indirect case passwordPolicy(Okta.PasswordPolicy)
        indirect case profileEnrollmentPolicy(Okta.ProfileEnrollmentPolicy)
        indirect case postAuthSessionPolicy(Okta.PostAuthSessionPolicy)
        indirect case entityRiskPolicy(Okta.EntityRiskPolicy)
        indirect case sessionViolationDetectionPolicy(Okta.SessionViolationDetectionPolicy)
        indirect case deviceSignalCollectionPolicy(Okta.DeviceSignalCollectionPolicy)
        indirect case clientUpdatePolicy(Okta.ClientUpdatePolicy)
        indirect case identityClaimSourcingPolicy(Okta.IdentityClaimSourcingPolicy)
        case other(JSON)
    }
}

extension OktaContracts4.Api.V1.Policies.Request.ListQuery.TypeValue {
    public var description: String { rawValue }
}

extension OktaContracts4.Api.V1.Policies.Request.ListQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case accessPolicy = "ACCESS_POLICY"
        case entityRisk = "ENTITY_RISK"
        case idpDiscovery = "IDP_DISCOVERY"
        case mfaEnroll = "MFA_ENROLL"
        case oktaSignOn = "OKTA_SIGN_ON"
        case password = "PASSWORD"
        case postAuthSession = "POST_AUTH_SESSION"
        case profileEnrollment = "PROFILE_ENROLLMENT"
        case deviceSignalCollection = "DEVICE_SIGNAL_COLLECTION"
        case sessionViolationDetection = "SESSION_VIOLATION_DETECTION"
        case clientUpdate = "CLIENT_UPDATE"
        case identityClaimSourcing = "IDENTITY_CLAIM_SOURCING"
    }
}

extension OktaContracts4.Api.V1.Policies.Reply.List {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("ACCESS_POLICY") { return .accessPolicy(try Okta.AccessPolicy.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("IDP_DISCOVERY") { return .idpDiscoveryPolicy(try Okta.IdpDiscoveryPolicy.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("MFA_ENROLL") { return .authenticatorEnrollmentPolicy(try Okta.AuthenticatorEnrollmentPolicy.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("OKTA_SIGN_ON") { return .oktaSignOnPolicy(try Okta.OktaSignOnPolicy.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("PASSWORD") { return .passwordPolicy(try Okta.PasswordPolicy.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("PROFILE_ENROLLMENT") { return .profileEnrollmentPolicy(try Okta.ProfileEnrollmentPolicy.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("POST_AUTH_SESSION") { return .postAuthSessionPolicy(try Okta.PostAuthSessionPolicy.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ENTITY_RISK") { return .entityRiskPolicy(try Okta.EntityRiskPolicy.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("SESSION_VIOLATION_DETECTION") {
                    return .sessionViolationDetectionPolicy(try Okta.SessionViolationDetectionPolicy.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("DEVICE_SIGNAL_COLLECTION") { return .deviceSignalCollectionPolicy(try Okta.DeviceSignalCollectionPolicy.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("CLIENT_UPDATE") { return .clientUpdatePolicy(try Okta.ClientUpdatePolicy.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("IDENTITY_CLAIM_SOURCING") { return .identityClaimSourcingPolicy(try Okta.IdentityClaimSourcingPolicy.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .accessPolicy(let value): try Okta.AccessPolicy.coder.json(value)
                case .idpDiscoveryPolicy(let value): try Okta.IdpDiscoveryPolicy.coder.json(value)
                case .authenticatorEnrollmentPolicy(let value): try Okta.AuthenticatorEnrollmentPolicy.coder.json(value)
                case .oktaSignOnPolicy(let value): try Okta.OktaSignOnPolicy.coder.json(value)
                case .passwordPolicy(let value): try Okta.PasswordPolicy.coder.json(value)
                case .profileEnrollmentPolicy(let value): try Okta.ProfileEnrollmentPolicy.coder.json(value)
                case .postAuthSessionPolicy(let value): try Okta.PostAuthSessionPolicy.coder.json(value)
                case .entityRiskPolicy(let value): try Okta.EntityRiskPolicy.coder.json(value)
                case .sessionViolationDetectionPolicy(let value): try Okta.SessionViolationDetectionPolicy.coder.json(value)
                case .deviceSignalCollectionPolicy(let value): try Okta.DeviceSignalCollectionPolicy.coder.json(value)
                case .clientUpdatePolicy(let value): try Okta.ClientUpdatePolicy.coder.json(value)
                case .identityClaimSourcingPolicy(let value): try Okta.IdentityClaimSourcingPolicy.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OktaContracts4.Api.V1.Policies.Request.CreateBody {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("ACCESS_POLICY") { return .accessPolicy(try Okta.AccessPolicy.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("MFA_ENROLL") { return .authenticatorEnrollmentPolicy(try Okta.AuthenticatorEnrollmentPolicy.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("OKTA_SIGN_ON") { return .oktaSignOnPolicy(try Okta.OktaSignOnPolicy.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("PASSWORD") { return .passwordPolicy(try Okta.PasswordPolicy.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("PROFILE_ENROLLMENT") { return .profileEnrollmentPolicy(try Okta.ProfileEnrollmentPolicy.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("DEVICE_SIGNAL_COLLECTION") { return .deviceSignalCollectionPolicy(try Okta.DeviceSignalCollectionPolicy.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .accessPolicy(let value): try Okta.AccessPolicy.coder.json(value)
                case .authenticatorEnrollmentPolicy(let value): try Okta.AuthenticatorEnrollmentPolicy.coder.json(value)
                case .oktaSignOnPolicy(let value): try Okta.OktaSignOnPolicy.coder.json(value)
                case .passwordPolicy(let value): try Okta.PasswordPolicy.coder.json(value)
                case .profileEnrollmentPolicy(let value): try Okta.ProfileEnrollmentPolicy.coder.json(value)
                case .deviceSignalCollectionPolicy(let value): try Okta.DeviceSignalCollectionPolicy.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OktaContracts4.Api.V1.Policies.Reply.Create {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("ACCESS_POLICY") { return .accessPolicy(try Okta.AccessPolicy.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("MFA_ENROLL") { return .authenticatorEnrollmentPolicy(try Okta.AuthenticatorEnrollmentPolicy.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("OKTA_SIGN_ON") { return .oktaSignOnPolicy(try Okta.OktaSignOnPolicy.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("PASSWORD") { return .passwordPolicy(try Okta.PasswordPolicy.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("PROFILE_ENROLLMENT") { return .profileEnrollmentPolicy(try Okta.ProfileEnrollmentPolicy.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("DEVICE_SIGNAL_COLLECTION") { return .deviceSignalCollectionPolicy(try Okta.DeviceSignalCollectionPolicy.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .accessPolicy(let value): try Okta.AccessPolicy.coder.json(value)
                case .authenticatorEnrollmentPolicy(let value): try Okta.AuthenticatorEnrollmentPolicy.coder.json(value)
                case .oktaSignOnPolicy(let value): try Okta.OktaSignOnPolicy.coder.json(value)
                case .passwordPolicy(let value): try Okta.PasswordPolicy.coder.json(value)
                case .profileEnrollmentPolicy(let value): try Okta.ProfileEnrollmentPolicy.coder.json(value)
                case .deviceSignalCollectionPolicy(let value): try Okta.DeviceSignalCollectionPolicy.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OktaContracts4.Api.V1.Policies.Reply.Get {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("ACCESS_POLICY") { return .accessPolicy(try Okta.AccessPolicy.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("IDP_DISCOVERY") { return .idpDiscoveryPolicy(try Okta.IdpDiscoveryPolicy.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("MFA_ENROLL") { return .authenticatorEnrollmentPolicy(try Okta.AuthenticatorEnrollmentPolicy.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("OKTA_SIGN_ON") { return .oktaSignOnPolicy(try Okta.OktaSignOnPolicy.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("PASSWORD") { return .passwordPolicy(try Okta.PasswordPolicy.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("PROFILE_ENROLLMENT") { return .profileEnrollmentPolicy(try Okta.ProfileEnrollmentPolicy.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("POST_AUTH_SESSION") { return .postAuthSessionPolicy(try Okta.PostAuthSessionPolicy.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ENTITY_RISK") { return .entityRiskPolicy(try Okta.EntityRiskPolicy.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("SESSION_VIOLATION_DETECTION") {
                    return .sessionViolationDetectionPolicy(try Okta.SessionViolationDetectionPolicy.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("DEVICE_SIGNAL_COLLECTION") { return .deviceSignalCollectionPolicy(try Okta.DeviceSignalCollectionPolicy.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("CLIENT_UPDATE") { return .clientUpdatePolicy(try Okta.ClientUpdatePolicy.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("IDENTITY_CLAIM_SOURCING") { return .identityClaimSourcingPolicy(try Okta.IdentityClaimSourcingPolicy.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .accessPolicy(let value): try Okta.AccessPolicy.coder.json(value)
                case .idpDiscoveryPolicy(let value): try Okta.IdpDiscoveryPolicy.coder.json(value)
                case .authenticatorEnrollmentPolicy(let value): try Okta.AuthenticatorEnrollmentPolicy.coder.json(value)
                case .oktaSignOnPolicy(let value): try Okta.OktaSignOnPolicy.coder.json(value)
                case .passwordPolicy(let value): try Okta.PasswordPolicy.coder.json(value)
                case .profileEnrollmentPolicy(let value): try Okta.ProfileEnrollmentPolicy.coder.json(value)
                case .postAuthSessionPolicy(let value): try Okta.PostAuthSessionPolicy.coder.json(value)
                case .entityRiskPolicy(let value): try Okta.EntityRiskPolicy.coder.json(value)
                case .sessionViolationDetectionPolicy(let value): try Okta.SessionViolationDetectionPolicy.coder.json(value)
                case .deviceSignalCollectionPolicy(let value): try Okta.DeviceSignalCollectionPolicy.coder.json(value)
                case .clientUpdatePolicy(let value): try Okta.ClientUpdatePolicy.coder.json(value)
                case .identityClaimSourcingPolicy(let value): try Okta.IdentityClaimSourcingPolicy.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OktaContracts4.Api.V1.Policies.Request.ReplaceBody {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("ACCESS_POLICY") { return .accessPolicy(try Okta.AccessPolicy.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("MFA_ENROLL") { return .authenticatorEnrollmentPolicy(try Okta.AuthenticatorEnrollmentPolicy.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("OKTA_SIGN_ON") { return .oktaSignOnPolicy(try Okta.OktaSignOnPolicy.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("PASSWORD") { return .passwordPolicy(try Okta.PasswordPolicy.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("PROFILE_ENROLLMENT") { return .profileEnrollmentPolicy(try Okta.ProfileEnrollmentPolicy.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("DEVICE_SIGNAL_COLLECTION") { return .deviceSignalCollectionPolicy(try Okta.DeviceSignalCollectionPolicy.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .accessPolicy(let value): try Okta.AccessPolicy.coder.json(value)
                case .authenticatorEnrollmentPolicy(let value): try Okta.AuthenticatorEnrollmentPolicy.coder.json(value)
                case .oktaSignOnPolicy(let value): try Okta.OktaSignOnPolicy.coder.json(value)
                case .passwordPolicy(let value): try Okta.PasswordPolicy.coder.json(value)
                case .profileEnrollmentPolicy(let value): try Okta.ProfileEnrollmentPolicy.coder.json(value)
                case .deviceSignalCollectionPolicy(let value): try Okta.DeviceSignalCollectionPolicy.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OktaContracts4.Api.V1.Policies.Reply.Replace {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("ACCESS_POLICY") { return .accessPolicy(try Okta.AccessPolicy.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("IDP_DISCOVERY") { return .idpDiscoveryPolicy(try Okta.IdpDiscoveryPolicy.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("MFA_ENROLL") { return .authenticatorEnrollmentPolicy(try Okta.AuthenticatorEnrollmentPolicy.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("OKTA_SIGN_ON") { return .oktaSignOnPolicy(try Okta.OktaSignOnPolicy.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("PASSWORD") { return .passwordPolicy(try Okta.PasswordPolicy.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("PROFILE_ENROLLMENT") { return .profileEnrollmentPolicy(try Okta.ProfileEnrollmentPolicy.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("POST_AUTH_SESSION") { return .postAuthSessionPolicy(try Okta.PostAuthSessionPolicy.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ENTITY_RISK") { return .entityRiskPolicy(try Okta.EntityRiskPolicy.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("SESSION_VIOLATION_DETECTION") {
                    return .sessionViolationDetectionPolicy(try Okta.SessionViolationDetectionPolicy.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("DEVICE_SIGNAL_COLLECTION") { return .deviceSignalCollectionPolicy(try Okta.DeviceSignalCollectionPolicy.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("CLIENT_UPDATE") { return .clientUpdatePolicy(try Okta.ClientUpdatePolicy.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("IDENTITY_CLAIM_SOURCING") { return .identityClaimSourcingPolicy(try Okta.IdentityClaimSourcingPolicy.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .accessPolicy(let value): try Okta.AccessPolicy.coder.json(value)
                case .idpDiscoveryPolicy(let value): try Okta.IdpDiscoveryPolicy.coder.json(value)
                case .authenticatorEnrollmentPolicy(let value): try Okta.AuthenticatorEnrollmentPolicy.coder.json(value)
                case .oktaSignOnPolicy(let value): try Okta.OktaSignOnPolicy.coder.json(value)
                case .passwordPolicy(let value): try Okta.PasswordPolicy.coder.json(value)
                case .profileEnrollmentPolicy(let value): try Okta.ProfileEnrollmentPolicy.coder.json(value)
                case .postAuthSessionPolicy(let value): try Okta.PostAuthSessionPolicy.coder.json(value)
                case .entityRiskPolicy(let value): try Okta.EntityRiskPolicy.coder.json(value)
                case .sessionViolationDetectionPolicy(let value): try Okta.SessionViolationDetectionPolicy.coder.json(value)
                case .deviceSignalCollectionPolicy(let value): try Okta.DeviceSignalCollectionPolicy.coder.json(value)
                case .clientUpdatePolicy(let value): try Okta.ClientUpdatePolicy.coder.json(value)
                case .identityClaimSourcingPolicy(let value): try Okta.IdentityClaimSourcingPolicy.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OktaContracts4.Api.V1.Policies.Reply.Clone {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("ACCESS_POLICY") { return .accessPolicy(try Okta.AccessPolicy.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("IDP_DISCOVERY") { return .idpDiscoveryPolicy(try Okta.IdpDiscoveryPolicy.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("MFA_ENROLL") { return .authenticatorEnrollmentPolicy(try Okta.AuthenticatorEnrollmentPolicy.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("OKTA_SIGN_ON") { return .oktaSignOnPolicy(try Okta.OktaSignOnPolicy.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("PASSWORD") { return .passwordPolicy(try Okta.PasswordPolicy.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("PROFILE_ENROLLMENT") { return .profileEnrollmentPolicy(try Okta.ProfileEnrollmentPolicy.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("POST_AUTH_SESSION") { return .postAuthSessionPolicy(try Okta.PostAuthSessionPolicy.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ENTITY_RISK") { return .entityRiskPolicy(try Okta.EntityRiskPolicy.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("SESSION_VIOLATION_DETECTION") {
                    return .sessionViolationDetectionPolicy(try Okta.SessionViolationDetectionPolicy.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("DEVICE_SIGNAL_COLLECTION") { return .deviceSignalCollectionPolicy(try Okta.DeviceSignalCollectionPolicy.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("CLIENT_UPDATE") { return .clientUpdatePolicy(try Okta.ClientUpdatePolicy.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("IDENTITY_CLAIM_SOURCING") { return .identityClaimSourcingPolicy(try Okta.IdentityClaimSourcingPolicy.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .accessPolicy(let value): try Okta.AccessPolicy.coder.json(value)
                case .idpDiscoveryPolicy(let value): try Okta.IdpDiscoveryPolicy.coder.json(value)
                case .authenticatorEnrollmentPolicy(let value): try Okta.AuthenticatorEnrollmentPolicy.coder.json(value)
                case .oktaSignOnPolicy(let value): try Okta.OktaSignOnPolicy.coder.json(value)
                case .passwordPolicy(let value): try Okta.PasswordPolicy.coder.json(value)
                case .profileEnrollmentPolicy(let value): try Okta.ProfileEnrollmentPolicy.coder.json(value)
                case .postAuthSessionPolicy(let value): try Okta.PostAuthSessionPolicy.coder.json(value)
                case .entityRiskPolicy(let value): try Okta.EntityRiskPolicy.coder.json(value)
                case .sessionViolationDetectionPolicy(let value): try Okta.SessionViolationDetectionPolicy.coder.json(value)
                case .deviceSignalCollectionPolicy(let value): try Okta.DeviceSignalCollectionPolicy.coder.json(value)
                case .clientUpdatePolicy(let value): try Okta.ClientUpdatePolicy.coder.json(value)
                case .identityClaimSourcingPolicy(let value): try Okta.IdentityClaimSourcingPolicy.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
