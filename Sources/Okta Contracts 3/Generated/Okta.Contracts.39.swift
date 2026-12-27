public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts3.Api.V1.Groups.Roles {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Targets: Targets.Interface, Sendable {
        public protocol Interface {
            var catalog: OktaContracts3.Api.V1.Groups.Roles.Targets.Catalog { get }
            var groups: OktaContracts3.Api.V1.Groups.Roles.Targets.Groups { get }
        }
    }
}

extension OktaContracts3.Api.V1.Groups.Roles.Targets: HTTP.Interface {}
