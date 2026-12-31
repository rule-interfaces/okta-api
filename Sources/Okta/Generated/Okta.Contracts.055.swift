public import Form
public import Okta_Calls_1
import Okta_Contracts_3
public import Okta_Types_1
public import Okta_Types_2

extension Okta.Path.Api.V1 {
    public struct EmailDomainsStep: Sendable {
        package let contract: OktaContracts.API
        package let emailDomainId: String
    }
}

extension Okta.Path.Api.V1 {
    public func emailDomains(_ emailDomainId: String) -> Okta.Path.Api.V1.EmailDomainsStep { .init(contract: contract, emailDomainId: emailDomainId) }
}

extension Okta.Path.Api.V1.EmailDomainsStep {
    public func get(expand: Okta.Joined<String>? = nil) async throws(Okta.Failure) -> Okta.EmailDomainResponseWithEmbedded {
        try await self.contract.api.v1.emailDomains.get(emailDomainId: self.emailDomainId, OktaContracts3.Api.V1.EmailDomains.Request.GetQuery(expand: expand))
    }

    public func replace(displayName: String, userName: String, expand: Okta.Joined<String>? = nil) async throws(Okta.Failure) -> Okta.EmailDomainResponse {
        try await self.contract.api.v1.emailDomains.replace(
            emailDomainId: self.emailDomainId,
            OktaContracts3.Api.V1.EmailDomains.Request.ReplaceQuery(expand: expand),
            OktaContracts3.Api.V1.EmailDomains.Request.Replace(displayName: displayName, userName: userName)
        )
    }

    public func delete(expand: Okta.Joined<String>? = nil) async throws(Okta.Failure) {
        try await self.contract.api.v1.emailDomains.delete(emailDomainId: self.emailDomainId, OktaContracts3.Api.V1.EmailDomains.Request.DeleteQuery(expand: expand))
    }

    public func verify() async throws(Okta.Failure) -> Okta.EmailDomainResponse { try await self.contract.api.v1.emailDomains.verify(emailDomainId: self.emailDomainId) }
}
