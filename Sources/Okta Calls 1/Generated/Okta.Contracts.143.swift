import Okta_Contracts_4
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.Meta {
    public struct Uischemas: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1.Meta {
    public var uischemas: Okta.Path.Api.V1.Meta.Uischemas { .init(contract: contract) }
}

extension Okta.Path.Api.V1.Meta.Uischemas {
    public func list() async throws(Okta.Failure) -> [Okta.UISchemasResponseObject] { try await self.contract.api.v1.meta.uischemas.list() }

    public func create(uiSchema: Okta.UISchemaObject? = nil) async throws(Okta.Failure) -> Okta.UISchemasResponseObject {
        try await self.contract.api.v1.meta.uischemas.create(OktaContracts4.Api.V1.Meta.Uischemas.Request.Create(uiSchema: uiSchema))
    }
}
