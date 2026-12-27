import Okta_Contracts_4
public import Okta_Types

extension Okta.Path.Api.V1.Meta.Types {
    public struct UserStep: Sendable {
        package let contract: OktaContracts.API
        package let typeId: String
    }
}

extension Okta.Path.Api.V1.Meta.Types {
    public func user(_ typeId: String) -> Okta.Path.Api.V1.Meta.Types.UserStep { .init(contract: contract, typeId: typeId) }
}

extension Okta.Path.Api.V1.Meta.Types.UserStep {
    public func get() async throws(Okta.Failure) -> Okta.UserType { try await self.contract.api.v1.meta.types.user.get(typeId: self.typeId) }

    public func update(description: String? = nil, displayName: String? = nil) async throws(Okta.Failure) -> Okta.UserType {
        try await self.contract.api.v1.meta.types.user.update(typeId: self.typeId, OktaContracts4.Api.V1.Meta.Types.User.Request.Update(description: description, displayName: displayName))
    }

    public func replace(description: String, displayName: String, name: String) async throws(Okta.Failure) -> Okta.UserType {
        try await self.contract.api.v1.meta.types.user.replace(
            typeId: self.typeId,
            OktaContracts4.Api.V1.Meta.Types.User.Request.Replace(description: description, displayName: displayName, name: name)
        )
    }

    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.meta.types.user.delete(typeId: self.typeId) }
}
