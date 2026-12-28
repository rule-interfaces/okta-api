public import Okta_Calls_1
import Okta_Contracts_3
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.Api.V1.IdentitySourcesStep.GroupsStep {
    public struct Membership: Sendable {
        package let contract: OktaContracts.API
        package let identitySourceId: String
        package let groupOrExternalId: String
    }
}

extension Okta.Path.Api.V1.IdentitySourcesStep.GroupsStep {
    public var membership: Okta.Path.Api.V1.IdentitySourcesStep.GroupsStep.Membership { .init(contract: contract, identitySourceId: identitySourceId, groupOrExternalId: groupOrExternalId) }
}

extension Okta.Path.Api.V1.IdentitySourcesStep.GroupsStep.Membership {
    public func get(after: String? = nil, limit: Int32? = nil) async throws(Okta.Failure) -> Okta.GroupMembershipsResponseSchema {
        try await self.contract.api.v1.identitySources.groups.membership.get(
            identitySourceId: self.identitySourceId,
            groupOrExternalId: self.groupOrExternalId,
            OktaContracts3.Api.V1.IdentitySources.Groups.Membership.Request.GetQuery(after: after, limit: limit)
        )
    }

    public func create(memberExternalId: String? = nil) async throws(Okta.Failure) {
        try await self.contract.api.v1.identitySources.groups.membership.create(
            identitySourceId: self.identitySourceId,
            groupOrExternalId: self.groupOrExternalId,
            OktaContracts3.Api.V1.IdentitySources.Groups.Membership.Request.Create(memberExternalId: memberExternalId)
        )
    }
}
