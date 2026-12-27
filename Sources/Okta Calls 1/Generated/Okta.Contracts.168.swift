import Okta_Contracts_4
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.Api.V1.Org.Privacy.OktaSupport {
    public struct Cases: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1.Org.Privacy.OktaSupport {
    public var cases: Okta.Path.Api.V1.Org.Privacy.OktaSupport.Cases { .init(contract: contract) }
}

extension Okta.Path.Api.V1.Org.Privacy.OktaSupport.Cases {
    public func get() async throws(Okta.Failure) -> Okta.OktaSupportCases { try await self.contract.api.v1.org.privacy.oktaSupport.casesValue.get() }
}
