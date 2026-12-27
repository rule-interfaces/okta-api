import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Okta_Types
public import Okta_Types_1

extension OktaContracts.API.AttackProtection.Api.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AuthenticatorSettings: AuthenticatorSettings.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Okta.Failure) -> Okta.AttackProtectionAuthenticatorSettings
            func replace(_ request: OktaContracts.API.AttackProtection.Api.V1.AuthenticatorSettings.Request.Replace) async throws(Okta.Failure) -> Okta.AttackProtectionAuthenticatorSettings
        }
    }
}

extension OktaContracts.API.AttackProtection.Api.V1.AuthenticatorSettings: HTTP.Interface {}

extension OktaContracts.API.AttackProtection.Api.V1.AuthenticatorSettings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "attack-protection/api/v1/authenticator-settings"
    }
}

extension OktaContracts.API.AttackProtection.Api.V1.AuthenticatorSettings.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "attack-protection/api/v1/authenticator-settings"
        HTTP.Body.json(OktaContracts.API.AttackProtection.Api.V1.AuthenticatorSettings.Request.Replace.self)
    }
}

extension OktaContracts.API.AttackProtection.Api.V1.AuthenticatorSettings {
    public enum Request {}
}

extension OktaContracts.API.AttackProtection.Api.V1.AuthenticatorSettings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("verifyKnowledgeSecondWhen2faRequired")
        public var verifyKnowledgeSecondWhen2faRequired: Bool?

        public init(verifyKnowledgeSecondWhen2faRequired: Bool? = nil) {
            self.verifyKnowledgeSecondWhen2faRequired = verifyKnowledgeSecondWhen2faRequired
        }
    }
}
