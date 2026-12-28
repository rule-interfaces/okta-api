public import HTTP
public import HTTP_Router_Reply
public import Okta_Calls_1
public import Okta_Contracts_5
public import Okta_Types
public import Okta_Types_2

extension Okta.Path.Api.V1.UsersStep {
    public struct Risk: Sendable {
        package let contract: OktaContracts.API
        package let userId: String
    }
}

extension Okta.Path.Api.V1.UsersStep {
    public var risk: Okta.Path.Api.V1.UsersStep.Risk { .init(contract: contract, userId: userId) }
}

extension Okta.Path.Api.V1.UsersStep.Risk {
    public func get() async throws(Okta.Failure) -> OktaContracts5.Api.V1.Users.Risk.Reply.Get { try await self.contract.api.v1.users.risk.get(userId: self.userId) }

    public func replace(riskLevel: OktaContracts5.Api.V1.Users.Risk.Request.Replace.RiskLevel, riskReason: String? = nil) async throws(Okta.Failure) -> Okta.UserRiskPutResponse {
        try await self.contract.api.v1.users.risk.replace(userId: self.userId, OktaContracts5.Api.V1.Users.Risk.Request.Replace(riskLevel: riskLevel, riskReason: riskReason)).body
    }

    public func replaceReply(
        riskLevel: OktaContracts5.Api.V1.Users.Risk.Request.Replace.RiskLevel,
        riskReason: String? = nil
    ) async throws(Okta.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Okta.UserRiskPutResponse> {
        try await self.contract.api.v1.users.risk.replace(userId: self.userId, OktaContracts5.Api.V1.Users.Risk.Request.Replace(riskLevel: riskLevel, riskReason: riskReason))
    }
}
