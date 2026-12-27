public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts5.Api.V1.Users.Roles.Targets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Catalog: Catalog.Interface, Sendable {
        public protocol Interface {
            var apps: OktaContracts5.Api.V1.Users.Roles.Targets.Catalog.Apps { get }
        }
    }
}

extension OktaContracts5.Api.V1.Users.Roles.Targets.Catalog: HTTP.Interface {}
