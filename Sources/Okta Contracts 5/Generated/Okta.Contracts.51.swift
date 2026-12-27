public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Okta_Types
public import Okta_Types_1

extension OktaContracts5.Api.V1.Users.Factors {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Questions: Questions.Interface, Sendable {
        public protocol Interface {
            func list(userId: String) async throws(Okta.Failure) -> [Okta.UserFactorSecurityQuestionProfile]
        }
    }
}

extension OktaContracts5.Api.V1.Users.Factors.Questions: HTTP.Interface {}

extension OktaContracts5.Api.V1.Users.Factors.Questions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/users"
        \.userId
        "factors/questions"
    }
}
