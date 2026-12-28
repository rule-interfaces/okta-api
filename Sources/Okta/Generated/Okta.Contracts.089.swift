public import Okta_Calls_1
import Okta_Contracts_3
public import Okta_Types

extension Okta.Path.Api.V1.IdentitySourcesStep.GroupsStep {
    public struct MembershipStep: Sendable {
        package let contract: OktaContracts.API
        package let identitySourceId: String
        package let groupOrExternalId: String
        package let memberExternalId: String
    }
}

extension Okta.Path.Api.V1.IdentitySourcesStep.GroupsStep {
    public func membership(_ memberExternalId: String) -> Okta.Path.Api.V1.IdentitySourcesStep.GroupsStep.MembershipStep {
        .init(contract: contract, identitySourceId: identitySourceId, groupOrExternalId: groupOrExternalId, memberExternalId: memberExternalId)
    }
}

extension Okta.Path.Api.V1.IdentitySourcesStep.GroupsStep.MembershipStep {
    public func delete() async throws(Okta.Failure) {
        try await self.contract.api.v1.identitySources.groups.membership.delete(
            identitySourceId: self.identitySourceId,
            groupOrExternalId: self.groupOrExternalId,
            memberExternalId: self.memberExternalId
        )
    }
}
