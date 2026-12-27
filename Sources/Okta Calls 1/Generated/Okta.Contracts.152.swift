public import Okta_Types

extension Okta.Path.Api.V1.Org.Factors {
    public struct YubikeyToken: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1.Org.Factors {
    public var yubikeyToken: Okta.Path.Api.V1.Org.Factors.YubikeyToken { .init(contract: contract) }
}
