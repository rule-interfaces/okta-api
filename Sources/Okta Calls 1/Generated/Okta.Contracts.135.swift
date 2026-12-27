import Okta_Contracts_4
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.Meta.Schemas.User {
    public struct LinkedObjectsStep: Sendable {
        package let contract: OktaContracts.API
        package let linkedObjectName: String
    }
}

extension Okta.Path.Api.V1.Meta.Schemas.User {
    public func linkedObjects(_ linkedObjectName: String) -> Okta.Path.Api.V1.Meta.Schemas.User.LinkedObjectsStep { .init(contract: contract, linkedObjectName: linkedObjectName) }
}

extension Okta.Path.Api.V1.Meta.Schemas.User.LinkedObjectsStep {
    public func get() async throws(Okta.Failure) -> Okta.LinkedObject { try await self.contract.api.v1.meta.schemas.user.linkedObjects.get(linkedObjectName: self.linkedObjectName) }

    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.meta.schemas.user.linkedObjects.delete(linkedObjectName: self.linkedObjectName) }
}
