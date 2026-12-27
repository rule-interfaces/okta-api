public import Okta_Calls_1
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.AttackProtection.Api.V1 {
    public struct AuthenticatorSettings: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.AttackProtection.Api.V1 {
    public var authenticatorSettings: Okta.Path.AttackProtection.Api.V1.AuthenticatorSettings { .init(contract: contract) }
}

extension Okta.Path.AttackProtection.Api.V1.AuthenticatorSettings {
    public func get() async throws(Okta.Failure) -> Okta.AttackProtectionAuthenticatorSettings { try await self.contract.attackProtection.api.v1.authenticatorSettings.get() }

    public func replace(verifyKnowledgeSecondWhen2faRequired: Bool? = nil) async throws(Okta.Failure) -> Okta.AttackProtectionAuthenticatorSettings {
        try await self.contract.attackProtection.api.v1.authenticatorSettings.replace(
            OktaContracts.API.AttackProtection.Api.V1.AuthenticatorSettings.Request.Replace(verifyKnowledgeSecondWhen2faRequired: verifyKnowledgeSecondWhen2faRequired)
        )
    }
}
