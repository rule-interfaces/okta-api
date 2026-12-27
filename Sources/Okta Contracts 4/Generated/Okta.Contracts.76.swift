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

extension OktaContracts4.Api.V1.Policies {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rules: Rules.Interface, Sendable {
        public protocol Interface {
            var lifecycle: OktaContracts4.Api.V1.Policies.Rules.Lifecycle { get }
            func list(policyId: String, _ query: OktaContracts4.Api.V1.Policies.Rules.Request.ListQuery) async throws(Okta.Failure) -> [OktaContracts4.Api.V1.Policies.Rules.Reply.List]
            func create(
                policyId: String,
                _ query: OktaContracts4.Api.V1.Policies.Rules.Request.CreateQuery,
                _ request: OktaContracts4.Api.V1.Policies.Rules.Request.CreateBody
            ) async throws(Okta.Failure) -> OktaContracts4.Api.V1.Policies.Rules.Reply.Create
            func get(policyId: String, ruleId: String) async throws(Okta.Failure) -> OktaContracts4.Api.V1.Policies.Rules.Reply.Get
            func replace(
                policyId: String,
                ruleId: String,
                _ request: OktaContracts4.Api.V1.Policies.Rules.Request.ReplaceBody
            ) async throws(Okta.Failure) -> OktaContracts4.Api.V1.Policies.Rules.Reply.Replace
            func delete(policyId: String, ruleId: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts4.Api.V1.Policies.Rules: HTTP.Interface {}

extension OktaContracts4.Api.V1.Policies.Rules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/policies"
        \.policyId
        "rules"
        HTTP.Query.form(OktaContracts4.Api.V1.Policies.Rules.Request.ListQuery.self)
    }
}

extension OktaContracts4.Api.V1.Policies.Rules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/policies"
        \.policyId
        "rules"
        HTTP.Query.form(OktaContracts4.Api.V1.Policies.Rules.Request.CreateQuery.self)
        HTTP.Body.json(OktaContracts4.Api.V1.Policies.Rules.Request.CreateBody.self)
    }
}

extension OktaContracts4.Api.V1.Policies.Rules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/policies"
        \.policyId
        "rules"
        \.ruleId
    }
}

extension OktaContracts4.Api.V1.Policies.Rules.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/policies"
        \.policyId
        "rules"
        \.ruleId
        HTTP.Body.json(OktaContracts4.Api.V1.Policies.Rules.Request.ReplaceBody.self)
    }
}

extension OktaContracts4.Api.V1.Policies.Rules.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/policies"
        \.policyId
        "rules"
        \.ruleId
    }
}

extension OktaContracts4.Api.V1.Policies.Rules {
    public enum Request {}
}

extension OktaContracts4.Api.V1.Policies.Rules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: String?

        public init(limit: String? = nil) {
            self.limit = limit
        }
    }
}

extension OktaContracts4.Api.V1.Policies.Rules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var limit: String?
        public var activate: Bool?

        public init(limit: String? = nil, activate: Bool? = nil) {
            self.limit = limit
            self.activate = activate
        }
    }
}

extension OktaContracts4.Api.V1.Policies.Rules.Request {
    public enum CreateBody: Hashable, Sendable, JSON.Coded {
        indirect case accessPolicyRule(Okta.AccessPolicyRule)
        indirect case passwordPolicyRule(Okta.PasswordPolicyRule)
        indirect case profileEnrollmentPolicyRule(Okta.ProfileEnrollmentPolicyRule)
        indirect case oktaSignOnPolicyRule(Okta.OktaSignOnPolicyRule)
        indirect case idpDiscoveryPolicyRule(Okta.IdpDiscoveryPolicyRule)
        indirect case postAuthSessionPolicyRule(Okta.PostAuthSessionPolicyRule)
        indirect case entityRiskPolicyRule(Okta.EntityRiskPolicyRule)
        indirect case authenticatorEnrollmentPolicyRule(Okta.AuthenticatorEnrollmentPolicyRule)
        indirect case sessionViolationDetectionPolicyRule(Okta.SessionViolationDetectionPolicyRule)
        indirect case deviceSignalCollectionPolicyRule(Okta.DeviceSignalCollectionPolicyRule)
        indirect case clientUpdatePolicyRule(Okta.ClientUpdatePolicyRule)
        indirect case identityClaimSourcingPolicyRule(Okta.IdentityClaimSourcingPolicyRule)
        case other(JSON)
    }
}

extension OktaContracts4.Api.V1.Policies.Rules.Request {
    public enum ReplaceBody: Hashable, Sendable, JSON.Coded {
        indirect case accessPolicyRule(Okta.AccessPolicyRule)
        indirect case passwordPolicyRule(Okta.PasswordPolicyRule)
        indirect case profileEnrollmentPolicyRule(Okta.ProfileEnrollmentPolicyRule)
        indirect case oktaSignOnPolicyRule(Okta.OktaSignOnPolicyRule)
        indirect case idpDiscoveryPolicyRule(Okta.IdpDiscoveryPolicyRule)
        indirect case postAuthSessionPolicyRule(Okta.PostAuthSessionPolicyRule)
        indirect case entityRiskPolicyRule(Okta.EntityRiskPolicyRule)
        indirect case authenticatorEnrollmentPolicyRule(Okta.AuthenticatorEnrollmentPolicyRule)
        indirect case sessionViolationDetectionPolicyRule(Okta.SessionViolationDetectionPolicyRule)
        indirect case deviceSignalCollectionPolicyRule(Okta.DeviceSignalCollectionPolicyRule)
        indirect case clientUpdatePolicyRule(Okta.ClientUpdatePolicyRule)
        indirect case identityClaimSourcingPolicyRule(Okta.IdentityClaimSourcingPolicyRule)
        case other(JSON)
    }
}

extension OktaContracts4.Api.V1.Policies.Rules {
    public enum Reply {}
}

extension OktaContracts4.Api.V1.Policies.Rules.Reply {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case accessPolicyRule(Okta.AccessPolicyRule)
        indirect case passwordPolicyRule(Okta.PasswordPolicyRule)
        indirect case profileEnrollmentPolicyRule(Okta.ProfileEnrollmentPolicyRule)
        indirect case oktaSignOnPolicyRule(Okta.OktaSignOnPolicyRule)
        indirect case idpDiscoveryPolicyRule(Okta.IdpDiscoveryPolicyRule)
        indirect case postAuthSessionPolicyRule(Okta.PostAuthSessionPolicyRule)
        indirect case entityRiskPolicyRule(Okta.EntityRiskPolicyRule)
        indirect case authenticatorEnrollmentPolicyRule(Okta.AuthenticatorEnrollmentPolicyRule)
        indirect case sessionViolationDetectionPolicyRule(Okta.SessionViolationDetectionPolicyRule)
        indirect case deviceSignalCollectionPolicyRule(Okta.DeviceSignalCollectionPolicyRule)
        indirect case clientUpdatePolicyRule(Okta.ClientUpdatePolicyRule)
        indirect case identityClaimSourcingPolicyRule(Okta.IdentityClaimSourcingPolicyRule)
        case other(JSON)
    }
}

extension OktaContracts4.Api.V1.Policies.Rules.Reply {
    public enum Create: Hashable, Sendable, JSON.Coded {
        indirect case accessPolicyRule(Okta.AccessPolicyRule)
        indirect case passwordPolicyRule(Okta.PasswordPolicyRule)
        indirect case profileEnrollmentPolicyRule(Okta.ProfileEnrollmentPolicyRule)
        indirect case oktaSignOnPolicyRule(Okta.OktaSignOnPolicyRule)
        indirect case idpDiscoveryPolicyRule(Okta.IdpDiscoveryPolicyRule)
        indirect case postAuthSessionPolicyRule(Okta.PostAuthSessionPolicyRule)
        indirect case entityRiskPolicyRule(Okta.EntityRiskPolicyRule)
        indirect case authenticatorEnrollmentPolicyRule(Okta.AuthenticatorEnrollmentPolicyRule)
        indirect case sessionViolationDetectionPolicyRule(Okta.SessionViolationDetectionPolicyRule)
        indirect case deviceSignalCollectionPolicyRule(Okta.DeviceSignalCollectionPolicyRule)
        indirect case clientUpdatePolicyRule(Okta.ClientUpdatePolicyRule)
        indirect case identityClaimSourcingPolicyRule(Okta.IdentityClaimSourcingPolicyRule)
        case other(JSON)
    }
}

extension OktaContracts4.Api.V1.Policies.Rules.Reply {
    public enum Get: Hashable, Sendable, JSON.Coded {
        indirect case accessPolicyRule(Okta.AccessPolicyRule)
        indirect case passwordPolicyRule(Okta.PasswordPolicyRule)
        indirect case profileEnrollmentPolicyRule(Okta.ProfileEnrollmentPolicyRule)
        indirect case oktaSignOnPolicyRule(Okta.OktaSignOnPolicyRule)
        indirect case idpDiscoveryPolicyRule(Okta.IdpDiscoveryPolicyRule)
        indirect case postAuthSessionPolicyRule(Okta.PostAuthSessionPolicyRule)
        indirect case entityRiskPolicyRule(Okta.EntityRiskPolicyRule)
        indirect case authenticatorEnrollmentPolicyRule(Okta.AuthenticatorEnrollmentPolicyRule)
        indirect case sessionViolationDetectionPolicyRule(Okta.SessionViolationDetectionPolicyRule)
        indirect case deviceSignalCollectionPolicyRule(Okta.DeviceSignalCollectionPolicyRule)
        indirect case clientUpdatePolicyRule(Okta.ClientUpdatePolicyRule)
        indirect case identityClaimSourcingPolicyRule(Okta.IdentityClaimSourcingPolicyRule)
        case other(JSON)
    }
}

extension OktaContracts4.Api.V1.Policies.Rules.Reply {
    public enum Replace: Hashable, Sendable, JSON.Coded {
        indirect case accessPolicyRule(Okta.AccessPolicyRule)
        indirect case passwordPolicyRule(Okta.PasswordPolicyRule)
        indirect case profileEnrollmentPolicyRule(Okta.ProfileEnrollmentPolicyRule)
        indirect case oktaSignOnPolicyRule(Okta.OktaSignOnPolicyRule)
        indirect case idpDiscoveryPolicyRule(Okta.IdpDiscoveryPolicyRule)
        indirect case postAuthSessionPolicyRule(Okta.PostAuthSessionPolicyRule)
        indirect case entityRiskPolicyRule(Okta.EntityRiskPolicyRule)
        indirect case authenticatorEnrollmentPolicyRule(Okta.AuthenticatorEnrollmentPolicyRule)
        indirect case sessionViolationDetectionPolicyRule(Okta.SessionViolationDetectionPolicyRule)
        indirect case deviceSignalCollectionPolicyRule(Okta.DeviceSignalCollectionPolicyRule)
        indirect case clientUpdatePolicyRule(Okta.ClientUpdatePolicyRule)
        indirect case identityClaimSourcingPolicyRule(Okta.IdentityClaimSourcingPolicyRule)
        case other(JSON)
    }
}

extension OktaContracts4.Api.V1.Policies.Rules.Reply.List {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("ACCESS_POLICY") { return .accessPolicyRule(try Okta.AccessPolicyRule.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("PASSWORD") { return .passwordPolicyRule(try Okta.PasswordPolicyRule.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("PROFILE_ENROLLMENT") { return .profileEnrollmentPolicyRule(try Okta.ProfileEnrollmentPolicyRule.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("SIGN_ON") { return .oktaSignOnPolicyRule(try Okta.OktaSignOnPolicyRule.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("IDP_DISCOVERY") { return .idpDiscoveryPolicyRule(try Okta.IdpDiscoveryPolicyRule.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("POST_AUTH_SESSION") { return .postAuthSessionPolicyRule(try Okta.PostAuthSessionPolicyRule.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ENTITY_RISK") { return .entityRiskPolicyRule(try Okta.EntityRiskPolicyRule.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("MFA_ENROLL") { return .authenticatorEnrollmentPolicyRule(try Okta.AuthenticatorEnrollmentPolicyRule.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("SESSION_VIOLATION_DETECTION") {
                    return .sessionViolationDetectionPolicyRule(try Okta.SessionViolationDetectionPolicyRule.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("DEVICE_SIGNAL_COLLECTION") { return .deviceSignalCollectionPolicyRule(try Okta.DeviceSignalCollectionPolicyRule.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("CLIENT_UPDATE") { return .clientUpdatePolicyRule(try Okta.ClientUpdatePolicyRule.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("IDENTITY_CLAIM_SOURCING") { return .identityClaimSourcingPolicyRule(try Okta.IdentityClaimSourcingPolicyRule.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .accessPolicyRule(let value): try Okta.AccessPolicyRule.coder.json(value)
                case .passwordPolicyRule(let value): try Okta.PasswordPolicyRule.coder.json(value)
                case .profileEnrollmentPolicyRule(let value): try Okta.ProfileEnrollmentPolicyRule.coder.json(value)
                case .oktaSignOnPolicyRule(let value): try Okta.OktaSignOnPolicyRule.coder.json(value)
                case .idpDiscoveryPolicyRule(let value): try Okta.IdpDiscoveryPolicyRule.coder.json(value)
                case .postAuthSessionPolicyRule(let value): try Okta.PostAuthSessionPolicyRule.coder.json(value)
                case .entityRiskPolicyRule(let value): try Okta.EntityRiskPolicyRule.coder.json(value)
                case .authenticatorEnrollmentPolicyRule(let value): try Okta.AuthenticatorEnrollmentPolicyRule.coder.json(value)
                case .sessionViolationDetectionPolicyRule(let value): try Okta.SessionViolationDetectionPolicyRule.coder.json(value)
                case .deviceSignalCollectionPolicyRule(let value): try Okta.DeviceSignalCollectionPolicyRule.coder.json(value)
                case .clientUpdatePolicyRule(let value): try Okta.ClientUpdatePolicyRule.coder.json(value)
                case .identityClaimSourcingPolicyRule(let value): try Okta.IdentityClaimSourcingPolicyRule.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OktaContracts4.Api.V1.Policies.Rules.Request.CreateBody {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("ACCESS_POLICY") { return .accessPolicyRule(try Okta.AccessPolicyRule.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("PASSWORD") { return .passwordPolicyRule(try Okta.PasswordPolicyRule.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("PROFILE_ENROLLMENT") { return .profileEnrollmentPolicyRule(try Okta.ProfileEnrollmentPolicyRule.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("SIGN_ON") { return .oktaSignOnPolicyRule(try Okta.OktaSignOnPolicyRule.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("IDP_DISCOVERY") { return .idpDiscoveryPolicyRule(try Okta.IdpDiscoveryPolicyRule.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("POST_AUTH_SESSION") { return .postAuthSessionPolicyRule(try Okta.PostAuthSessionPolicyRule.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ENTITY_RISK") { return .entityRiskPolicyRule(try Okta.EntityRiskPolicyRule.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("MFA_ENROLL") { return .authenticatorEnrollmentPolicyRule(try Okta.AuthenticatorEnrollmentPolicyRule.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("SESSION_VIOLATION_DETECTION") {
                    return .sessionViolationDetectionPolicyRule(try Okta.SessionViolationDetectionPolicyRule.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("DEVICE_SIGNAL_COLLECTION") { return .deviceSignalCollectionPolicyRule(try Okta.DeviceSignalCollectionPolicyRule.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("CLIENT_UPDATE") { return .clientUpdatePolicyRule(try Okta.ClientUpdatePolicyRule.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("IDENTITY_CLAIM_SOURCING") { return .identityClaimSourcingPolicyRule(try Okta.IdentityClaimSourcingPolicyRule.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .accessPolicyRule(let value): try Okta.AccessPolicyRule.coder.json(value)
                case .passwordPolicyRule(let value): try Okta.PasswordPolicyRule.coder.json(value)
                case .profileEnrollmentPolicyRule(let value): try Okta.ProfileEnrollmentPolicyRule.coder.json(value)
                case .oktaSignOnPolicyRule(let value): try Okta.OktaSignOnPolicyRule.coder.json(value)
                case .idpDiscoveryPolicyRule(let value): try Okta.IdpDiscoveryPolicyRule.coder.json(value)
                case .postAuthSessionPolicyRule(let value): try Okta.PostAuthSessionPolicyRule.coder.json(value)
                case .entityRiskPolicyRule(let value): try Okta.EntityRiskPolicyRule.coder.json(value)
                case .authenticatorEnrollmentPolicyRule(let value): try Okta.AuthenticatorEnrollmentPolicyRule.coder.json(value)
                case .sessionViolationDetectionPolicyRule(let value): try Okta.SessionViolationDetectionPolicyRule.coder.json(value)
                case .deviceSignalCollectionPolicyRule(let value): try Okta.DeviceSignalCollectionPolicyRule.coder.json(value)
                case .clientUpdatePolicyRule(let value): try Okta.ClientUpdatePolicyRule.coder.json(value)
                case .identityClaimSourcingPolicyRule(let value): try Okta.IdentityClaimSourcingPolicyRule.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OktaContracts4.Api.V1.Policies.Rules.Reply.Create {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("ACCESS_POLICY") { return .accessPolicyRule(try Okta.AccessPolicyRule.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("PASSWORD") { return .passwordPolicyRule(try Okta.PasswordPolicyRule.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("PROFILE_ENROLLMENT") { return .profileEnrollmentPolicyRule(try Okta.ProfileEnrollmentPolicyRule.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("SIGN_ON") { return .oktaSignOnPolicyRule(try Okta.OktaSignOnPolicyRule.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("IDP_DISCOVERY") { return .idpDiscoveryPolicyRule(try Okta.IdpDiscoveryPolicyRule.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("POST_AUTH_SESSION") { return .postAuthSessionPolicyRule(try Okta.PostAuthSessionPolicyRule.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ENTITY_RISK") { return .entityRiskPolicyRule(try Okta.EntityRiskPolicyRule.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("MFA_ENROLL") { return .authenticatorEnrollmentPolicyRule(try Okta.AuthenticatorEnrollmentPolicyRule.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("SESSION_VIOLATION_DETECTION") {
                    return .sessionViolationDetectionPolicyRule(try Okta.SessionViolationDetectionPolicyRule.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("DEVICE_SIGNAL_COLLECTION") { return .deviceSignalCollectionPolicyRule(try Okta.DeviceSignalCollectionPolicyRule.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("CLIENT_UPDATE") { return .clientUpdatePolicyRule(try Okta.ClientUpdatePolicyRule.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("IDENTITY_CLAIM_SOURCING") { return .identityClaimSourcingPolicyRule(try Okta.IdentityClaimSourcingPolicyRule.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .accessPolicyRule(let value): try Okta.AccessPolicyRule.coder.json(value)
                case .passwordPolicyRule(let value): try Okta.PasswordPolicyRule.coder.json(value)
                case .profileEnrollmentPolicyRule(let value): try Okta.ProfileEnrollmentPolicyRule.coder.json(value)
                case .oktaSignOnPolicyRule(let value): try Okta.OktaSignOnPolicyRule.coder.json(value)
                case .idpDiscoveryPolicyRule(let value): try Okta.IdpDiscoveryPolicyRule.coder.json(value)
                case .postAuthSessionPolicyRule(let value): try Okta.PostAuthSessionPolicyRule.coder.json(value)
                case .entityRiskPolicyRule(let value): try Okta.EntityRiskPolicyRule.coder.json(value)
                case .authenticatorEnrollmentPolicyRule(let value): try Okta.AuthenticatorEnrollmentPolicyRule.coder.json(value)
                case .sessionViolationDetectionPolicyRule(let value): try Okta.SessionViolationDetectionPolicyRule.coder.json(value)
                case .deviceSignalCollectionPolicyRule(let value): try Okta.DeviceSignalCollectionPolicyRule.coder.json(value)
                case .clientUpdatePolicyRule(let value): try Okta.ClientUpdatePolicyRule.coder.json(value)
                case .identityClaimSourcingPolicyRule(let value): try Okta.IdentityClaimSourcingPolicyRule.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OktaContracts4.Api.V1.Policies.Rules.Reply.Get {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("ACCESS_POLICY") { return .accessPolicyRule(try Okta.AccessPolicyRule.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("PASSWORD") { return .passwordPolicyRule(try Okta.PasswordPolicyRule.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("PROFILE_ENROLLMENT") { return .profileEnrollmentPolicyRule(try Okta.ProfileEnrollmentPolicyRule.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("SIGN_ON") { return .oktaSignOnPolicyRule(try Okta.OktaSignOnPolicyRule.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("IDP_DISCOVERY") { return .idpDiscoveryPolicyRule(try Okta.IdpDiscoveryPolicyRule.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("POST_AUTH_SESSION") { return .postAuthSessionPolicyRule(try Okta.PostAuthSessionPolicyRule.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ENTITY_RISK") { return .entityRiskPolicyRule(try Okta.EntityRiskPolicyRule.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("MFA_ENROLL") { return .authenticatorEnrollmentPolicyRule(try Okta.AuthenticatorEnrollmentPolicyRule.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("SESSION_VIOLATION_DETECTION") {
                    return .sessionViolationDetectionPolicyRule(try Okta.SessionViolationDetectionPolicyRule.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("DEVICE_SIGNAL_COLLECTION") { return .deviceSignalCollectionPolicyRule(try Okta.DeviceSignalCollectionPolicyRule.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("CLIENT_UPDATE") { return .clientUpdatePolicyRule(try Okta.ClientUpdatePolicyRule.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("IDENTITY_CLAIM_SOURCING") { return .identityClaimSourcingPolicyRule(try Okta.IdentityClaimSourcingPolicyRule.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .accessPolicyRule(let value): try Okta.AccessPolicyRule.coder.json(value)
                case .passwordPolicyRule(let value): try Okta.PasswordPolicyRule.coder.json(value)
                case .profileEnrollmentPolicyRule(let value): try Okta.ProfileEnrollmentPolicyRule.coder.json(value)
                case .oktaSignOnPolicyRule(let value): try Okta.OktaSignOnPolicyRule.coder.json(value)
                case .idpDiscoveryPolicyRule(let value): try Okta.IdpDiscoveryPolicyRule.coder.json(value)
                case .postAuthSessionPolicyRule(let value): try Okta.PostAuthSessionPolicyRule.coder.json(value)
                case .entityRiskPolicyRule(let value): try Okta.EntityRiskPolicyRule.coder.json(value)
                case .authenticatorEnrollmentPolicyRule(let value): try Okta.AuthenticatorEnrollmentPolicyRule.coder.json(value)
                case .sessionViolationDetectionPolicyRule(let value): try Okta.SessionViolationDetectionPolicyRule.coder.json(value)
                case .deviceSignalCollectionPolicyRule(let value): try Okta.DeviceSignalCollectionPolicyRule.coder.json(value)
                case .clientUpdatePolicyRule(let value): try Okta.ClientUpdatePolicyRule.coder.json(value)
                case .identityClaimSourcingPolicyRule(let value): try Okta.IdentityClaimSourcingPolicyRule.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OktaContracts4.Api.V1.Policies.Rules.Request.ReplaceBody {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("ACCESS_POLICY") { return .accessPolicyRule(try Okta.AccessPolicyRule.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("PASSWORD") { return .passwordPolicyRule(try Okta.PasswordPolicyRule.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("PROFILE_ENROLLMENT") { return .profileEnrollmentPolicyRule(try Okta.ProfileEnrollmentPolicyRule.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("SIGN_ON") { return .oktaSignOnPolicyRule(try Okta.OktaSignOnPolicyRule.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("IDP_DISCOVERY") { return .idpDiscoveryPolicyRule(try Okta.IdpDiscoveryPolicyRule.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("POST_AUTH_SESSION") { return .postAuthSessionPolicyRule(try Okta.PostAuthSessionPolicyRule.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ENTITY_RISK") { return .entityRiskPolicyRule(try Okta.EntityRiskPolicyRule.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("MFA_ENROLL") { return .authenticatorEnrollmentPolicyRule(try Okta.AuthenticatorEnrollmentPolicyRule.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("SESSION_VIOLATION_DETECTION") {
                    return .sessionViolationDetectionPolicyRule(try Okta.SessionViolationDetectionPolicyRule.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("DEVICE_SIGNAL_COLLECTION") { return .deviceSignalCollectionPolicyRule(try Okta.DeviceSignalCollectionPolicyRule.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("CLIENT_UPDATE") { return .clientUpdatePolicyRule(try Okta.ClientUpdatePolicyRule.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("IDENTITY_CLAIM_SOURCING") { return .identityClaimSourcingPolicyRule(try Okta.IdentityClaimSourcingPolicyRule.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .accessPolicyRule(let value): try Okta.AccessPolicyRule.coder.json(value)
                case .passwordPolicyRule(let value): try Okta.PasswordPolicyRule.coder.json(value)
                case .profileEnrollmentPolicyRule(let value): try Okta.ProfileEnrollmentPolicyRule.coder.json(value)
                case .oktaSignOnPolicyRule(let value): try Okta.OktaSignOnPolicyRule.coder.json(value)
                case .idpDiscoveryPolicyRule(let value): try Okta.IdpDiscoveryPolicyRule.coder.json(value)
                case .postAuthSessionPolicyRule(let value): try Okta.PostAuthSessionPolicyRule.coder.json(value)
                case .entityRiskPolicyRule(let value): try Okta.EntityRiskPolicyRule.coder.json(value)
                case .authenticatorEnrollmentPolicyRule(let value): try Okta.AuthenticatorEnrollmentPolicyRule.coder.json(value)
                case .sessionViolationDetectionPolicyRule(let value): try Okta.SessionViolationDetectionPolicyRule.coder.json(value)
                case .deviceSignalCollectionPolicyRule(let value): try Okta.DeviceSignalCollectionPolicyRule.coder.json(value)
                case .clientUpdatePolicyRule(let value): try Okta.ClientUpdatePolicyRule.coder.json(value)
                case .identityClaimSourcingPolicyRule(let value): try Okta.IdentityClaimSourcingPolicyRule.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OktaContracts4.Api.V1.Policies.Rules.Reply.Replace {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("ACCESS_POLICY") { return .accessPolicyRule(try Okta.AccessPolicyRule.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("PASSWORD") { return .passwordPolicyRule(try Okta.PasswordPolicyRule.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("PROFILE_ENROLLMENT") { return .profileEnrollmentPolicyRule(try Okta.ProfileEnrollmentPolicyRule.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("SIGN_ON") { return .oktaSignOnPolicyRule(try Okta.OktaSignOnPolicyRule.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("IDP_DISCOVERY") { return .idpDiscoveryPolicyRule(try Okta.IdpDiscoveryPolicyRule.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("POST_AUTH_SESSION") { return .postAuthSessionPolicyRule(try Okta.PostAuthSessionPolicyRule.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ENTITY_RISK") { return .entityRiskPolicyRule(try Okta.EntityRiskPolicyRule.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("MFA_ENROLL") { return .authenticatorEnrollmentPolicyRule(try Okta.AuthenticatorEnrollmentPolicyRule.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("SESSION_VIOLATION_DETECTION") {
                    return .sessionViolationDetectionPolicyRule(try Okta.SessionViolationDetectionPolicyRule.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("DEVICE_SIGNAL_COLLECTION") { return .deviceSignalCollectionPolicyRule(try Okta.DeviceSignalCollectionPolicyRule.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("CLIENT_UPDATE") { return .clientUpdatePolicyRule(try Okta.ClientUpdatePolicyRule.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("IDENTITY_CLAIM_SOURCING") { return .identityClaimSourcingPolicyRule(try Okta.IdentityClaimSourcingPolicyRule.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .accessPolicyRule(let value): try Okta.AccessPolicyRule.coder.json(value)
                case .passwordPolicyRule(let value): try Okta.PasswordPolicyRule.coder.json(value)
                case .profileEnrollmentPolicyRule(let value): try Okta.ProfileEnrollmentPolicyRule.coder.json(value)
                case .oktaSignOnPolicyRule(let value): try Okta.OktaSignOnPolicyRule.coder.json(value)
                case .idpDiscoveryPolicyRule(let value): try Okta.IdpDiscoveryPolicyRule.coder.json(value)
                case .postAuthSessionPolicyRule(let value): try Okta.PostAuthSessionPolicyRule.coder.json(value)
                case .entityRiskPolicyRule(let value): try Okta.EntityRiskPolicyRule.coder.json(value)
                case .authenticatorEnrollmentPolicyRule(let value): try Okta.AuthenticatorEnrollmentPolicyRule.coder.json(value)
                case .sessionViolationDetectionPolicyRule(let value): try Okta.SessionViolationDetectionPolicyRule.coder.json(value)
                case .deviceSignalCollectionPolicyRule(let value): try Okta.DeviceSignalCollectionPolicyRule.coder.json(value)
                case .clientUpdatePolicyRule(let value): try Okta.ClientUpdatePolicyRule.coder.json(value)
                case .identityClaimSourcingPolicyRule(let value): try Okta.IdentityClaimSourcingPolicyRule.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
