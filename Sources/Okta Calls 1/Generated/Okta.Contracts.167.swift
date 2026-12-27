import Okta_Contracts_4
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.Org.Privacy {
    public struct OktaSupport: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1.Org.Privacy {
    public var oktaSupport: Okta.Path.Api.V1.Org.Privacy.OktaSupport { .init(contract: contract) }
}

extension Okta.Path.Api.V1.Org.Privacy.OktaSupport {
    public func get() async throws(Okta.Failure) -> Okta.OrgOktaSupportSettingsObj { try await self.contract.api.v1.org.privacy.oktaSupport.get() }
}
