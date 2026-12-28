public import HTTP
public import HTTP_Router_Reply
public import Okta_Calls_1
public import Okta_Contracts_5
public import Okta_Types
public import Okta_Types_1

extension Okta.Path.Api.V1.UsersStep {
    public struct FactorsStep: Sendable {
        package let contract: OktaContracts.API
        package let userId: String
        package let factorId: String
    }
}

extension Okta.Path.Api.V1.UsersStep {
    public func factors(_ factorId: String) -> Okta.Path.Api.V1.UsersStep.FactorsStep { .init(contract: contract, userId: userId, factorId: factorId) }
}

extension Okta.Path.Api.V1.UsersStep.FactorsStep {
    public func get() async throws(Okta.Failure) -> Okta.UserFactor { try await self.contract.api.v1.users.factors.get(userId: self.userId, factorId: self.factorId) }

    public func delete(removeRecoveryEnrollment: Bool? = nil) async throws(Okta.Failure) {
        try await self.contract.api.v1.users.factors.delete(
            userId: self.userId,
            factorId: self.factorId,
            OktaContracts5.Api.V1.Users.Factors.Request.DeleteQuery(removeRecoveryEnrollment: removeRecoveryEnrollment)
        )
    }

    public func resend(
        _ query: OktaContracts5.Api.V1.Users.Factors.Request.ResendQuery,
        _ request: OktaContracts5.Api.V1.Users.Factors.Request.ResendBody
    ) async throws(Okta.Failure) -> OktaContracts5.Api.V1.Users.Factors.Reply.Resend {
        try await self.contract.api.v1.users.factors.resend(userId: self.userId, factorId: self.factorId, query, request)
    }

    public func verify(
        _ query: OktaContracts5.Api.V1.Users.Factors.Request.VerifyQuery,
        _ headers: OktaContracts5.Api.V1.Users.Factors.Request.VerifyHeaders,
        _ request: Okta.UserFactorVerifyRequest
    ) async throws(Okta.Failure) -> OktaContracts5.Api.V1.Users.Factors.Reply.VerifyReply {
        try await self.contract.api.v1.users.factors.verify(userId: self.userId, factorId: self.factorId, query, headers, request).body
    }

    public func verifyReply(
        _ query: OktaContracts5.Api.V1.Users.Factors.Request.VerifyQuery,
        _ headers: OktaContracts5.Api.V1.Users.Factors.Request.VerifyHeaders,
        _ request: Okta.UserFactorVerifyRequest
    ) async throws(Okta.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, OktaContracts5.Api.V1.Users.Factors.Reply.VerifyReply> {
        try await self.contract.api.v1.users.factors.verify(userId: self.userId, factorId: self.factorId, query, headers, request)
    }
}
