public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts5.Api.V1.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Credentials: Credentials.Interface, Sendable {
        public protocol Interface {
            var changePassword: OktaContracts5.Api.V1.Users.Credentials.ChangePassword { get }
            var changeRecoveryQuestion: OktaContracts5.Api.V1.Users.Credentials.ChangeRecoveryQuestion { get }
            var forgotPassword: OktaContracts5.Api.V1.Users.Credentials.ForgotPassword { get }
            var forgotPasswordRecoveryQuestion: OktaContracts5.Api.V1.Users.Credentials.ForgotPasswordRecoveryQuestion { get }
        }
    }
}

extension OktaContracts5.Api.V1.Users.Credentials: HTTP.Interface {}
