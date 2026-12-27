public import Okta_Types

extension Okta.Path.Api.V1 {
    public struct Iam: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1 {
    public var iam: Okta.Path.Api.V1.Iam { .init(contract: contract) }
}

extension Okta.Path.Api.V1.Iam {
    public struct Assignees: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1.Iam {
    public var assignees: Okta.Path.Api.V1.Iam.Assignees { .init(contract: contract) }
}
