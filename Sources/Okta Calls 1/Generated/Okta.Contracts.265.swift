public import Okta_Contracts_1
public import Okta_Types
public import Okta_Types_1
public import Okta_Types_2

extension Okta.Path.Api.V1.AuthenticatorsStep {
    public struct Aaguids: Sendable {
        package let contract: OktaContracts.API
        package let authenticatorId: String
    }
}

extension Okta.Path.Api.V1.AuthenticatorsStep {
    public var aaguids: Okta.Path.Api.V1.AuthenticatorsStep.Aaguids { .init(contract: contract, authenticatorId: authenticatorId) }
}

extension Okta.Path.Api.V1.AuthenticatorsStep.Aaguids {
    public func list() async throws(Okta.Failure) -> [Okta.CustomAAGUIDResponseObject] { try await self.contract.api.v1.authenticators.aaguids.list(authenticatorId: self.authenticatorId) }

    public func create(
        aaguid: String? = nil,
        attestationRootCertificates: [OktaContracts1.Api.V1.Authenticators.Aaguids.Request.Create.AttestationRootCertificates]? = nil,
        authenticatorCharacteristics: Okta.AAGUIDAuthenticatorCharacteristics? = nil
    ) async throws(Okta.Failure) -> Okta.CustomAAGUIDResponseObject {
        try await self.contract.api.v1.authenticators.aaguids.create(
            authenticatorId: self.authenticatorId,
            OktaContracts1.Api.V1.Authenticators.Aaguids.Request.Create(
                aaguid: aaguid,
                attestationRootCertificates: attestationRootCertificates,
                authenticatorCharacteristics: authenticatorCharacteristics
            )
        )
    }
}
