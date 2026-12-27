public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Okta_Types
public import Okta_Types_1
public import Okta_Types_2

extension OktaContracts5.Api.V1.Users.Factors {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Transactions: Transactions.Interface, Sendable {
        public protocol Interface {
            func get(userId: String, factorId: String, transactionId: String) async throws(Okta.Failure) -> OktaContracts5.Api.V1.Users.Factors.Transactions.Reply.Get
        }
    }
}

extension OktaContracts5.Api.V1.Users.Factors.Transactions: HTTP.Interface {}

extension OktaContracts5.Api.V1.Users.Factors.Transactions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/users"
        \.userId
        "factors"
        \.factorId
        "transactions"
        \.transactionId
    }
}

extension OktaContracts5.Api.V1.Users.Factors.Transactions {
    public enum Reply {}
}

extension OktaContracts5.Api.V1.Users.Factors.Transactions.Reply {
    public enum Get: Hashable, Sendable, JSON.Coded {
        indirect case userFactorPushTransactionWaitingNoNmc(Okta.UserFactorPushTransactionWaitingNoNMC)
        indirect case userFactorPushTransactionWaitingNmc(Okta.UserFactorPushTransactionWaitingNMC)
        indirect case userFactorPushTransaction(Okta.UserFactorPushTransaction)
        indirect case userFactorPushTransactionRejected(Okta.UserFactorPushTransactionRejected)
        indirect case userFactorPushTransactionTimeout(Okta.UserFactorPushTransactionTimeout)
        case other(JSON)
    }
}

extension OktaContracts5.Api.V1.Users.Factors.Transactions.Reply.Get {
    public static var coder: Okta.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["factorResult"] == .string("WAITING") {
                    return .userFactorPushTransactionWaitingNoNmc(try Okta.UserFactorPushTransactionWaitingNoNMC.coder.parse(json: json))
                }
                if json.isObject && json["factorResult"] == .string("WAITING (with number matching challenge)") {
                    return .userFactorPushTransactionWaitingNmc(try Okta.UserFactorPushTransactionWaitingNMC.coder.parse(json: json))
                }
                if json.isObject && json["factorResult"] == .string("SUCCESS") { return .userFactorPushTransaction(try Okta.UserFactorPushTransaction.coder.parse(json: json)) }
                if json.isObject && json["factorResult"] == .string("REJECTED") { return .userFactorPushTransactionRejected(try Okta.UserFactorPushTransactionRejected.coder.parse(json: json)) }
                if json.isObject && json["factorResult"] == .string("TIMEOUT") { return .userFactorPushTransactionTimeout(try Okta.UserFactorPushTransactionTimeout.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .userFactorPushTransactionWaitingNoNmc(let value): try Okta.UserFactorPushTransactionWaitingNoNMC.coder.json(value)
                case .userFactorPushTransactionWaitingNmc(let value): try Okta.UserFactorPushTransactionWaitingNMC.coder.json(value)
                case .userFactorPushTransaction(let value): try Okta.UserFactorPushTransaction.coder.json(value)
                case .userFactorPushTransactionRejected(let value): try Okta.UserFactorPushTransactionRejected.coder.json(value)
                case .userFactorPushTransactionTimeout(let value): try Okta.UserFactorPushTransactionTimeout.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
