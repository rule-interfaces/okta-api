import Okta_Contracts_4
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.Meta {
    public struct UischemasStep: Sendable {
        package let contract: OktaContracts.API
        package let id: String
    }
}

extension Okta.Path.Api.V1.Meta {
    public func uischemas(_ id: String) -> Okta.Path.Api.V1.Meta.UischemasStep { .init(contract: contract, id: id) }
}

extension Okta.Path.Api.V1.Meta.UischemasStep {
    public func get() async throws(Okta.Failure) -> Okta.UISchemasResponseObject { try await self.contract.api.v1.meta.uischemas.get(id: self.id) }

    public func replace(uiSchema: Okta.UISchemaObject? = nil) async throws(Okta.Failure) -> Okta.UISchemasResponseObject {
        try await self.contract.api.v1.meta.uischemas.replace(id: self.id, OktaContracts4.Api.V1.Meta.Uischemas.Request.Replace(uiSchema: uiSchema))
    }

    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.meta.uischemas.delete(id: self.id) }
}
