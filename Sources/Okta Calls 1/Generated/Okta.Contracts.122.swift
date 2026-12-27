public import Coder
public import IETF_RFC_3339
public import JSON
import Okta_Contracts_4
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.Api.V1.Idps.Credentials {
    public struct KeysStep: Sendable {
        package let contract: OktaContracts.API
        package let kid: String
    }
}

extension Okta.Path.Api.V1.Idps.Credentials {
    public func keys(_ kid: String) -> Okta.Path.Api.V1.Idps.Credentials.KeysStep { .init(contract: contract, kid: kid) }
}

extension Okta.Path.Api.V1.Idps.Credentials.KeysStep {
    public func get() async throws(Okta.Failure) -> Okta.IdPKeyCredential { try await self.contract.api.v1.idps.credentials.keys.get(kid: self.kid) }

    public func replace(
        created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        e: String? = nil,
        expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        kid: String? = nil,
        kty: String? = nil,
        lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        n: String? = nil,
        use: String? = nil,
        x5c: [String]? = nil,
        x5tS256: String? = nil,
        additional: [String: JSON] = [:]
    ) async throws(Okta.Failure) -> Okta.IdPKeyCredential {
        try await self.contract.api.v1.idps.credentials.keys.replace(
            kid: self.kid,
            OktaContracts4.Api.V1.Idps.Credentials.Keys.Request.Replace(
                created: created,
                e: e,
                expiresAt: expiresAt,
                kid: kid,
                kty: kty,
                lastUpdated: lastUpdated,
                n: n,
                use: use,
                x5c: x5c,
                x5tS256: x5tS256,
                additional: additional
            )
        )
    }

    public func delete() async throws(Okta.Failure) { try await self.contract.api.v1.idps.credentials.keys.delete(kid: self.kid) }
}
