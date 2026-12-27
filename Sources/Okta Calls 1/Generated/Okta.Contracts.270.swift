public import Okta_Contracts_1
public import Okta_Types
public import Okta_Types_1
public import Okta_Types_2

extension Okta.Path.Api.V1.AuthenticatorsStep {
    public struct AaguidsStep: Sendable {
        package let contract: OktaContracts.API
        package let authenticatorId: String
        package let aaguid: String
    }
}

extension Okta.Path.Api.V1.AuthenticatorsStep {
    public func aaguids(_ aaguid: String) -> Okta.Path.Api.V1.AuthenticatorsStep.AaguidsStep { .init(contract: contract, authenticatorId: authenticatorId, aaguid: aaguid) }
}

extension Okta.Path.Api.V1.AuthenticatorsStep.AaguidsStep {
    public func get() async throws(Okta.Failure) -> Okta.CustomAAGUIDResponseObject {
        try await self.contract.api.v1.authenticators.aaguids.get(authenticatorId: self.authenticatorId, aaguid: self.aaguid)
    }

    public func replace(
        attestationRootCertificates: [OktaContracts1.Api.V1.Authenticators.Aaguids.Request.Replace.AttestationRootCertificates]? = nil,
        authenticatorCharacteristics: Okta.AAGUIDAuthenticatorCharacteristics? = nil,
        name: String? = nil
    ) async throws(Okta.Failure) -> Okta.CustomAAGUIDResponseObject {
        try await self.contract.api.v1.authenticators.aaguids.replace(
            authenticatorId: self.authenticatorId,
            aaguid: self.aaguid,
            OktaContracts1.Api.V1.Authenticators.Aaguids.Request.Replace(
                attestationRootCertificates: attestationRootCertificates,
                authenticatorCharacteristics: authenticatorCharacteristics,
                name: name
            )
        )
    }

    public func update(
        attestationRootCertificates: [OktaContracts1.Api.V1.Authenticators.Aaguids.Request.Update.AttestationRootCertificates]? = nil,
        authenticatorCharacteristics: Okta.AAGUIDAuthenticatorCharacteristics? = nil,
        name: String? = nil
    ) async throws(Okta.Failure) -> Okta.CustomAAGUIDResponseObject {
        try await self.contract.api.v1.authenticators.aaguids.update(
            authenticatorId: self.authenticatorId,
            aaguid: self.aaguid,
            OktaContracts1.Api.V1.Authenticators.Aaguids.Request.Update(
                attestationRootCertificates: attestationRootCertificates,
                authenticatorCharacteristics: authenticatorCharacteristics,
                name: name
            )
        )
    }

    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.authenticators.aaguids.delete(authenticatorId: self.authenticatorId, aaguid: self.aaguid) }
}
