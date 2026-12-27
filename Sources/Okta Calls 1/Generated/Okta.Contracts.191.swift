public import Okta_Types

extension Okta.Path.Api.V1 {
    public struct Sessions: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1 {
    public var sessions: Okta.Path.Api.V1.Sessions { .init(contract: contract) }
}
