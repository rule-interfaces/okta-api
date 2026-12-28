public import Okta_Calls_1
public import Okta_Contracts_3
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.Api.V1.GroupsStep {
    public struct Owners: Sendable {
        package let contract: OktaContracts.API
        package let groupId: String
    }
}

extension Okta.Path.Api.V1.GroupsStep {
    public var owners: Okta.Path.Api.V1.GroupsStep.Owners { .init(contract: contract, groupId: groupId) }
}

extension Okta.Path.Api.V1.GroupsStep.Owners {
    public func list(search: String? = nil, after: String? = nil, limit: Int32? = nil) async throws(Okta.Failure) -> [Okta.GroupOwner] {
        try await self.contract.api.v1.groups.owners.list(groupId: self.groupId, OktaContracts3.Api.V1.Groups.Owners.Request.ListQuery(search: search, after: after, limit: limit))
    }

    public func create(id: String? = nil, type: OktaContracts3.Api.V1.Groups.Owners.Request.Create.TypeValue? = nil) async throws(Okta.Failure) -> Okta.GroupOwner {
        try await self.contract.api.v1.groups.owners.create(groupId: self.groupId, OktaContracts3.Api.V1.Groups.Owners.Request.Create(id: id, type: type))
    }
}
