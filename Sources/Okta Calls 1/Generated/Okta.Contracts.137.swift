import Okta_Contracts_4
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.Meta.Schemas.AppsStep {
    public struct Default: Sendable {
        package let contract: OktaContracts.API
        package let appId: String
    }
}

extension Okta.Path.Api.V1.Meta.Schemas.AppsStep {
    public var `default`: Okta.Path.Api.V1.Meta.Schemas.AppsStep.Default { .init(contract: contract, appId: appId) }
}

extension Okta.Path.Api.V1.Meta.Schemas.AppsStep.Default {
    public func get() async throws(Okta.Failure) -> Okta.UserSchema { try await self.contract.api.v1.meta.schemas.apps.`default`.get(appId: self.appId) }

    public func create(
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
        try await self.contract.api.v1.meta.schemas.apps.`default`.create(
            appId: self.appId,
            OktaContracts4.Api.V1.Meta.Schemas.Apps.Default.Request.Create(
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
