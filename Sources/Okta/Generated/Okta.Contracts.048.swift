public import Okta_Calls_1
import Okta_Contracts_3
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.Api.V1.DirectoriesStep.Groups {
    public struct Modify: Sendable {
        package let contract: OktaContracts.API
        package let appInstanceId: String
    }
}

extension Okta.Path.Api.V1.DirectoriesStep.Groups {
    public var modify: Okta.Path.Api.V1.DirectoriesStep.Groups.Modify { .init(contract: contract, appInstanceId: appInstanceId) }
}

extension Okta.Path.Api.V1.DirectoriesStep.Groups.Modify {
    public func callAsFunction(id: String, parameters: Okta.Parameters) async throws(Okta.Failure) {
        try await self.contract.api.v1.directories.groups.modify(
            appInstanceId: self.appInstanceId,
            OktaContracts3.Api.V1.Directories.Groups.Modify.RequestValues.CallAsFunction(id: id, parameters: parameters)
        )
    }
}
