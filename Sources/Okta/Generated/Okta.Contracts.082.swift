public import Okta_Calls_1

extension Okta.Path.Api.V1 {
    public struct IdentitySourcesStep: Sendable {
        package let contract: OktaContracts.API
        package let identitySourceId: String
    }
}

extension Okta.Path.Api.V1 {
    public func identitySources(_ identitySourceId: String) -> Okta.Path.Api.V1.IdentitySourcesStep { .init(contract: contract, identitySourceId: identitySourceId) }
}
