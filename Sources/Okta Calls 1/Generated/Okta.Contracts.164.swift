import Okta_Contracts_4
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.Org.Privacy {
    public struct OktaCommunication: Sendable {
        package let contract: OktaContracts.API
    }
}

extension Okta.Path.Api.V1.Org.Privacy {
    public var oktaCommunication: Okta.Path.Api.V1.Org.Privacy.OktaCommunication { .init(contract: contract) }
}

extension Okta.Path.Api.V1.Org.Privacy.OktaCommunication {
    public func get() async throws(Okta.Failure) -> Okta.OrgOktaCommunicationSetting { try await self.contract.api.v1.org.privacy.oktaCommunication.get() }
}
