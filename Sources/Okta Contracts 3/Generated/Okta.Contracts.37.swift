public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts3.Api.V1.Groups.Roles.Targets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Catalog: Catalog.Interface, Sendable {
        public protocol Interface {
            var apps: OktaContracts3.Api.V1.Groups.Roles.Targets.Catalog.Apps { get }
        }
    }
}

extension OktaContracts3.Api.V1.Groups.Roles.Targets.Catalog: HTTP.Interface {}
