import Okta_Contracts_3
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.Iam.Governance {
    public struct OptIn: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1.Iam.Governance {
    public var optIn: Okta.Path.Api.V1.Iam.Governance.OptIn { .init(contract: contract) }
}

extension Okta.Path.Api.V1.Iam.Governance.OptIn {
    public func get() async throws(Okta.Failure) -> Okta.OptInStatusResponse { try await self.contract.api.v1.iam.governance.optIn.get() }

    public func callAsFunction() async throws(Okta.Failure) -> Okta.OptInStatusResponse { try await self.contract.api.v1.iam.governance.optIn() }
}
