public import Okta_Contracts_4
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.Meta.Schemas.Group {
    public struct Default: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1.Meta.Schemas.Group {
    public var `default`: Okta.Path.Api.V1.Meta.Schemas.Group.Default { .init(contract: contract) }
}

extension Okta.Path.Api.V1.Meta.Schemas.Group.Default {
    public func get() async throws(Okta.Failure) -> Okta.GroupSchema { try await self.contract.api.v1.meta.schemas.group.`default`.get() }

    public func create(
        schema: String? = nil,
        created: String? = nil,
        definitions: Okta.GroupSchemaDefinitions? = nil,
        description: String? = nil,
        id: String? = nil,
        lastUpdated: String? = nil,
        name: String? = nil,
        properties: Okta.UserSchemaProperties? = nil,
        title: String? = nil,
        type: String? = nil,
        links: Okta.LinksSelf? = nil
    ) async throws(Okta.Failure) -> Okta.GroupSchema {
        try await self.contract.api.v1.meta.schemas.group.`default`.create(
            Self.createRequest(
                schema: schema,
                created: created,
                definitions: definitions,
                description: description,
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

    @inline(never)
    private static func createRequest(
        schema: String? = nil,
        created: String? = nil,
        definitions: Okta.GroupSchemaDefinitions? = nil,
        description: String? = nil,
        id: String? = nil,
        lastUpdated: String? = nil,
        name: String? = nil,
        properties: Okta.UserSchemaProperties? = nil,
        title: String? = nil,
        type: String? = nil,
        links: Okta.LinksSelf? = nil
    ) -> OktaContracts4.Api.V1.Meta.Schemas.Group.Default.Request.Create {
        OktaContracts4.Api.V1.Meta.Schemas.Group.Default.Request.Create(
            schema: schema,
            created: created,
            definitions: definitions,
            description: description,
            id: id,
            lastUpdated: lastUpdated,
            name: name,
            properties: properties,
            title: title,
            type: type,
            links: links
        )
    }
}
