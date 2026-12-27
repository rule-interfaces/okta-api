public import Okta_Types

extension Okta.Path.Api.V1.Idps {
    public struct Credentials: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1.Idps {
    public var credentials: Okta.Path.Api.V1.Idps.Credentials { .init(contract: contract) }
}
