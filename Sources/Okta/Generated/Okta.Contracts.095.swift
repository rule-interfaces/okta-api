public import Okta_Calls_1
import Okta_Contracts_4
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.Api.V1.IdpsStep.Credentials.Keys {
    public struct Generate: Sendable {
        package let contract: OktaContracts.API
        package let idpId: String
    }
}

extension Okta.Path.Api.V1.IdpsStep.Credentials.Keys {
    public var generate: Okta.Path.Api.V1.IdpsStep.Credentials.Keys.Generate { .init(contract: contract, idpId: idpId) }
}

extension Okta.Path.Api.V1.IdpsStep.Credentials.Keys.Generate {
    public func callAsFunction(validityYears: Int32) async throws(Okta.Failure) -> Okta.IdPKeyCredential {
        try await self.contract.api.v1.idps.credentials.keys.generate(
            idpId: self.idpId,
            OktaContracts4.Api.V1.Idps.Credentials.Keys.Generate.RequestValues.CallAsFunctionQuery(validityYears: validityYears)
        )
    }
}
