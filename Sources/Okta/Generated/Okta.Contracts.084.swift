public import Okta_Calls_1
import Okta_Contracts_3
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.Api.V1.IdentitySourcesStep {
    public struct Groups: Sendable {
        package let contract: OktaContracts.API
        package let identitySourceId: String
    }
}

extension Okta.Path.Api.V1.IdentitySourcesStep {
    public var groups: Okta.Path.Api.V1.IdentitySourcesStep.Groups { .init(contract: contract, identitySourceId: identitySourceId) }
}

extension Okta.Path.Api.V1.IdentitySourcesStep.Groups {
    public func create(externalId: String? = nil, profile: Okta.IdentitySourceGroupProfileForUpsert? = nil) async throws(Okta.Failure) -> Okta.GroupsResponseSchema {
        try await self.contract.api.v1.identitySources.groups.create(
            identitySourceId: self.identitySourceId,
            OktaContracts3.Api.V1.IdentitySources.Groups.Request.Create(externalId: externalId, profile: profile)
        )
    }
}
