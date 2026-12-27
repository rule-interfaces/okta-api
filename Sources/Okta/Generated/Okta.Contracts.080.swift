public import Okta_Calls_1
import Okta_Contracts_3
public import Okta_Types

extension Okta.Path.Api.V1.GroupsStep {
    public struct UsersStep: Sendable {
        package let contract: OktaContracts.API
        package let groupId: String
        package let userId: String
    }
}

extension Okta.Path.Api.V1.GroupsStep {
    public func users(_ userId: String) -> Okta.Path.Api.V1.GroupsStep.UsersStep { .init(contract: contract, groupId: groupId, userId: userId) }
}

extension Okta.Path.Api.V1.GroupsStep.UsersStep {
    public func replace() async throws(Okta.Failure) { try await self.contract.api.v1.groups.users.replace(groupId: self.groupId, userId: self.userId) }

    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.groups.users.delete(groupId: self.groupId, userId: self.userId) }
}
