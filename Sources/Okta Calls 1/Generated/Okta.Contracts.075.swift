public import Okta_Types

extension Okta.Path.Api.V1 {
    public struct Directories: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1 {
    public var directories: Okta.Path.Api.V1.Directories { .init(contract: contract) }
}
