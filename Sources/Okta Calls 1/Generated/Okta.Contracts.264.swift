public import Coder
public import IETF_RFC_3339
public import Okta_Contracts_1
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1 {
    public struct AuthenticatorsStep: Sendable {
        package let contract: OktaContracts.API
        package let authenticatorId: String
    }
}

extension Okta.Path.Api.V1 {
    public func authenticators(_ authenticatorId: String) -> Okta.Path.Api.V1.AuthenticatorsStep { .init(contract: contract, authenticatorId: authenticatorId) }
}

extension Okta.Path.Api.V1.AuthenticatorsStep {
    public func get() async throws(Okta.Failure) -> Okta.AuthenticatorBase { try await self.contract.api.v1.authenticators.get(authenticatorId: self.authenticatorId) }

    public func replace(
        created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        description: String? = nil,
        id: String? = nil,
        key: OktaContracts1.Api.V1.Authenticators.Request.Replace.Key? = nil,
        lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        name: String? = nil,
        status: OktaContracts1.Api.V1.Authenticators.Request.Replace.Status? = nil,
        type: OktaContracts1.Api.V1.Authenticators.Request.Replace.TypeValue? = nil,
        links: Okta.AuthenticatorLinks? = nil
    ) async throws(Okta.Failure) -> Okta.AuthenticatorBase {
        try await self.contract.api.v1.authenticators.replace(
            authenticatorId: self.authenticatorId,
            OktaContracts1.Api.V1.Authenticators.Request.Replace(
                created: created,
                description: description,
                id: id,
                key: key,
                lastUpdated: lastUpdated,
                name: name,
                status: status,
                type: type,
                links: links
            )
        )
    }
}
