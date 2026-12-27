public import Okta_Types

extension Okta.Path.Api.V1.Iam {
    public struct Governance: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1.Iam {
    public var governance: Okta.Path.Api.V1.Iam.Governance { .init(contract: contract) }
}
