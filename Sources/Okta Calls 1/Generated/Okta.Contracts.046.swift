public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts.API.WebauthnRegistration.Api.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            var enrollments: OktaContracts.API.WebauthnRegistration.Api.V1.Users.Enrollments { get }
        }
    }
}

extension OktaContracts.API.WebauthnRegistration.Api.V1.Users: HTTP.Interface {}
