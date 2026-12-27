import Okta_Contracts_3
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1 {
    public struct Features: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1 {
    public var features: Okta.Path.Api.V1.Features { .init(contract: contract) }
}

extension Okta.Path.Api.V1.Features {
    public func list() async throws(Okta.Failure) -> [Okta.Feature] { try await self.contract.api.v1.features.list() }
}
