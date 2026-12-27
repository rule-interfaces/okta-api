public import Okta_Types

extension Okta.Path.Api.V1.Org {
    public struct OrgSettings: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1.Org {
    public var orgSettings: Okta.Path.Api.V1.Org.OrgSettings { .init(contract: contract) }
}
