public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Okta_Types
public import Okta_Types_1

extension OktaContracts4.Api.V1.Idps.Users.Credentials {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tokens: Tokens.Interface, Sendable {
        public protocol Interface {
            func list(idpId: String, userId: String) async throws(Okta.Failure) -> [Okta.SocialAuthToken]
        }
    }
}

extension OktaContracts4.Api.V1.Idps.Users.Credentials.Tokens: HTTP.Interface {}

extension OktaContracts4.Api.V1.Idps.Users.Credentials.Tokens.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/idps"
        \.idpId
        "users"
        \.userId
        "credentials/tokens"
    }
}
