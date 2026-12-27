import Okta_Contracts_4
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.Meta.Schemas {
    public struct UserStep: Sendable {
        package let contract: OktaContracts.API
        package let schemaId: String
    }
}

extension Okta.Path.Api.V1.Meta.Schemas {
    public func user(_ schemaId: String) -> Okta.Path.Api.V1.Meta.Schemas.UserStep { .init(contract: contract, schemaId: schemaId) }
}

extension Okta.Path.Api.V1.Meta.Schemas.UserStep {
    public func get() async throws(Okta.Failure) -> Okta.UserSchema { try await self.contract.api.v1.meta.schemas.user.get(schemaId: self.schemaId) }

    public func update(
        schema: String? = nil,
        created: String? = nil,
        definitions: Okta.UserSchemaDefinitions? = nil,
        id: String? = nil,
        lastUpdated: String? = nil,
        name: String? = nil,
        properties: Okta.UserSchemaProperties? = nil,
        title: String? = nil,
        type: String? = nil,
        links: Okta.LinksSelf? = nil
    ) async throws(Okta.Failure) -> Okta.UserSchema {
        try await self.contract.api.v1.meta.schemas.user.update(
            schemaId: self.schemaId,
            OktaContracts4.Api.V1.Meta.Schemas.User.Request.Update(
                schema: schema,
                created: created,
                definitions: definitions,
                id: id,
                lastUpdated: lastUpdated,
                name: name,
                properties: properties,
                title: title,
                type: type,
                links: links
            )
        )
    }
}
