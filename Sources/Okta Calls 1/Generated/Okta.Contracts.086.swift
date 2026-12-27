public import Okta_Types

extension Okta.Path.Api.V1 {
    public struct FirstPartyAppSettings: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1 {
    public var firstPartyAppSettings: Okta.Path.Api.V1.FirstPartyAppSettings { .init(contract: contract) }
}
