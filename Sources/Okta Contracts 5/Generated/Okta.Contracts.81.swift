public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts5.Api.V1.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Lifecycle: Lifecycle.Interface, Sendable {
        public protocol Interface {
            var activate: OktaContracts5.Api.V1.Users.Lifecycle.Activate { get }
            var deactivate: OktaContracts5.Api.V1.Users.Lifecycle.Deactivate { get }
            var expirePassword: OktaContracts5.Api.V1.Users.Lifecycle.ExpirePassword { get }
            var expirePasswordWithTempPassword: OktaContracts5.Api.V1.Users.Lifecycle.ExpirePasswordWithTempPassword { get }
            var reactivate: OktaContracts5.Api.V1.Users.Lifecycle.Reactivate { get }
            var resetFactors: OktaContracts5.Api.V1.Users.Lifecycle.ResetFactors { get }
            var resetPassword: OktaContracts5.Api.V1.Users.Lifecycle.ResetPassword { get }
            var suspend: OktaContracts5.Api.V1.Users.Lifecycle.Suspend { get }
            var unlock: OktaContracts5.Api.V1.Users.Lifecycle.Unlock { get }
            var unsuspend: OktaContracts5.Api.V1.Users.Lifecycle.Unsuspend { get }
        }
    }
}

extension OktaContracts5.Api.V1.Users.Lifecycle: HTTP.Interface {}
