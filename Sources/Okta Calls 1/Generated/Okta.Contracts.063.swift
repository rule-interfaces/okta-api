public import Coder
public import IETF_RFC_3339
public import Okta_Contracts_1
public import Okta_Types_2

extension Okta.Path.Api.V1 {
    public struct Authenticators: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1 {
    public var authenticators: Okta.Path.Api.V1.Authenticators { .init(contract: contract) }
}

extension Okta.Path.Api.V1.Authenticators {
    public func list() async throws(Okta.Failure) -> [OktaContracts1.Api.V1.Authenticators.Reply.List] { try await self.contract.api.v1.authenticators.list() }

    public func create(
        activate: Bool? = nil,
        created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        description: String? = nil,
        id: String? = nil,
        key: OktaContracts1.Api.V1.Authenticators.Request.Create.Key? = nil,
        lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        name: String? = nil,
        status: OktaContracts1.Api.V1.Authenticators.Request.Create.Status? = nil,
        type: OktaContracts1.Api.V1.Authenticators.Request.Create.TypeValue? = nil,
        links: Okta.AuthenticatorLinks? = nil
    ) async throws(Okta.Failure) -> Okta.AuthenticatorBase {
        try await self.contract.api.v1.authenticators.create(
            OktaContracts1.Api.V1.Authenticators.Request.CreateQuery(activate: activate),
            OktaContracts1.Api.V1.Authenticators.Request.Create(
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
