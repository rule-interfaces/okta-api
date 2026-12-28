public import Okta_Calls_1
import Okta_Contracts_3
public import Okta_Types

extension Okta.Path.Api.V1.GroupsStep {
    public struct OwnersStep: Sendable {
        package let contract: OktaContracts.API
        package let groupId: String
        package let ownerId: String
    }
}

extension Okta.Path.Api.V1.GroupsStep {
    public func owners(_ ownerId: String) -> Okta.Path.Api.V1.GroupsStep.OwnersStep { .init(contract: contract, groupId: groupId, ownerId: ownerId) }
}

extension Okta.Path.Api.V1.GroupsStep.OwnersStep {
    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.groups.owners.delete(groupId: self.groupId, ownerId: self.ownerId) }
}
