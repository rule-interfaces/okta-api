public import Okta_Calls_1
import Okta_Contracts_3
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.Api.V1.IdentitySourcesStep {
    public struct GroupsStep: Sendable {
        package let contract: OktaContracts.API
        package let identitySourceId: String
        package let groupOrExternalId: String
    }
}

extension Okta.Path.Api.V1.IdentitySourcesStep {
    public func groups(_ groupOrExternalId: String) -> Okta.Path.Api.V1.IdentitySourcesStep.GroupsStep {
        .init(contract: contract, identitySourceId: identitySourceId, groupOrExternalId: groupOrExternalId)
    }
}

extension Okta.Path.Api.V1.IdentitySourcesStep.GroupsStep {
    public func get() async throws(Okta.Failure) -> Okta.GroupsResponseSchema {
        try await self.contract.api.v1.identitySources.groups.get(identitySourceId: self.identitySourceId, groupOrExternalId: self.groupOrExternalId)
    }

    public func update(externalId: String? = nil, profile: Okta.IdentitySourceGroupProfileForUpsert? = nil) async throws(Okta.Failure) -> Okta.GroupsResponseSchema {
        try await self.contract.api.v1.identitySources.groups.update(
            identitySourceId: self.identitySourceId,
            groupOrExternalId: self.groupOrExternalId,
            OktaContracts3.Api.V1.IdentitySources.Groups.Request.Update(externalId: externalId, profile: profile)
        )
    }

    public func delete() async throws(Okta.Failure) {
        try await self.contract.api.v1.identitySources.groups.delete(identitySourceId: self.identitySourceId, groupOrExternalId: self.groupOrExternalId)
    }
}
