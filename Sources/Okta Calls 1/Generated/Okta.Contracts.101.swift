import Okta_Contracts_3
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.Iam.Governance {
    public struct OptOut: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1.Iam.Governance {
    public var optOut: Okta.Path.Api.V1.Iam.Governance.OptOut { .init(contract: contract) }
}

extension Okta.Path.Api.V1.Iam.Governance.OptOut {
    public func callAsFunction() async throws(Okta.Failure) -> Okta.OptInStatusResponse { try await self.contract.api.v1.iam.governance.optOut() }
}
