public import Okta_Calls_1
import Okta_Contracts_3
public import Okta_Types
public import Okta_Types_1
public import Okta_Types_2

extension Okta.Path.Api.V1 {
    public struct GroupsStep: Sendable {
        package let contract: OktaContracts.API
        package let groupId: String
    }
}

extension Okta.Path.Api.V1 {
    public func groups(_ groupId: String) -> Okta.Path.Api.V1.GroupsStep { .init(contract: contract, groupId: groupId) }
}

extension Okta.Path.Api.V1.GroupsStep {
    public func get() async throws(Okta.Failure) -> Okta.Group { try await self.contract.api.v1.groups.get(groupId: self.groupId) }

    public func replace(profile: Okta.OktaUserGroupProfile? = nil) async throws(Okta.Failure) -> Okta.Group {
        try await self.contract.api.v1.groups.replace(groupId: self.groupId, OktaContracts3.Api.V1.Groups.Request.Replace(profile: profile))
    }

    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.groups.delete(groupId: self.groupId) }
}
