import Okta_Contracts_3
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.Iam {
    public struct Roles: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1.Iam {
    public var roles: Okta.Path.Api.V1.Iam.Roles { .init(contract: contract) }
}

extension Okta.Path.Api.V1.Iam.Roles {
    public func get(after: String? = nil) async throws(Okta.Failure) -> Okta.IamRoles { try await self.contract.api.v1.iam.roles.get(OktaContracts3.Api.V1.Iam.Roles.Request.GetQuery(after: after)) }

    public func create(description: String, label: String, permissions: [String]) async throws(Okta.Failure) -> Okta.IamRole {
        try await self.contract.api.v1.iam.roles.create(OktaContracts3.Api.V1.Iam.Roles.Request.Create(description: description, label: label, permissions: permissions))
    }
}
