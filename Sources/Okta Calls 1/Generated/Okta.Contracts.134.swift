import Okta_Contracts_4
public import Okta_Types
public import Okta_Types_1
public import Okta_Types_2

extension Okta.Path.Api.V1.Meta.Schemas.User {
    public struct LinkedObjects: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1.Meta.Schemas.User {
    public var linkedObjects: Okta.Path.Api.V1.Meta.Schemas.User.LinkedObjects { .init(contract: contract) }
}

extension Okta.Path.Api.V1.Meta.Schemas.User.LinkedObjects {
    public func list() async throws(Okta.Failure) -> [Okta.LinkedObject] { try await self.contract.api.v1.meta.schemas.user.linkedObjects.list() }

    public func create(
        associated: Okta.LinkedObjectDetails? = nil,
        primary: Okta.LinkedObjectDetails? = nil,
        links: Okta.LinkedObjectLinksSelf? = nil
    ) async throws(Okta.Failure) -> Okta.LinkedObject {
        try await self.contract.api.v1.meta.schemas.user.linkedObjects.create(
            OktaContracts4.Api.V1.Meta.Schemas.User.LinkedObjects.Request.Create(associated: associated, primary: primary, links: links)
        )
    }
}
