public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Okta_Types
public import Okta_Types_1
public import Okta_Types_2

extension OktaContracts5.Api.V1.Users.Credentials {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ChangeRecoveryQuestion: ChangeRecoveryQuestion.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                userId: String,
                _ request: OktaContracts5.Api.V1.Users.Credentials.ChangeRecoveryQuestion.RequestValues.CallAsFunction
            ) async throws(Okta.Failure) -> Okta.UserCredentials
        }
    }
}

extension OktaContracts5.Api.V1.Users.Credentials.ChangeRecoveryQuestion: HTTP.Interface {}

extension OktaContracts5.Api.V1.Users.Credentials.ChangeRecoveryQuestion.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/users"
        \.userId
        "credentials/change_recovery_question"
        HTTP.Body.json(OktaContracts5.Api.V1.Users.Credentials.ChangeRecoveryQuestion.RequestValues.CallAsFunction.self)
    }
}

extension OktaContracts5.Api.V1.Users.Credentials.ChangeRecoveryQuestion {
    public enum RequestValues {}
}

extension OktaContracts5.Api.V1.Users.Credentials.ChangeRecoveryQuestion.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var password: Okta.PasswordCredential?
        public var provider: Okta.AuthenticationProvider?
        public var recoveryQuestion: Okta.RecoveryQuestionCredential?

        public init(password: Okta.PasswordCredential? = nil, provider: Okta.AuthenticationProvider? = nil, recoveryQuestion: Okta.RecoveryQuestionCredential? = nil) {
            self.password = password
            self.provider = provider
            self.recoveryQuestion = recoveryQuestion
        }
    }
}
