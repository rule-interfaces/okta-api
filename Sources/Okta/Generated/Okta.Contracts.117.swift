public import Okta_Calls_1
import Okta_Contracts_4
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.Api.V1 {
    public struct MappingsStep: Sendable {
        package let contract: OktaContracts.API
        package let mappingId: String
    }
}

extension Okta.Path.Api.V1 {
    public func mappings(_ mappingId: String) -> Okta.Path.Api.V1.MappingsStep { .init(contract: contract, mappingId: mappingId) }
}

extension Okta.Path.Api.V1.MappingsStep {
    public func get() async throws(Okta.Failure) -> Okta.ProfileMapping { try await self.contract.api.v1.mappings.get(mappingId: self.mappingId) }

    public func update(properties: Okta.ProfileMappingProperty) async throws(Okta.Failure) -> Okta.ProfileMapping {
        try await self.contract.api.v1.mappings.update(mappingId: self.mappingId, OktaContracts4.Api.V1.Mappings.Request.Update(properties: properties))
    }
}
