public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts4.Api.V1.Meta {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Schemas: Schemas.Interface, Sendable {
        public protocol Interface {
            var apps: OktaContracts4.Api.V1.Meta.Schemas.Apps { get }
            var group: OktaContracts4.Api.V1.Meta.Schemas.Group { get }
            var logStream: OktaContracts4.Api.V1.Meta.Schemas.LogStream { get }
            var user: OktaContracts4.Api.V1.Meta.Schemas.User { get }
        }
    }
}

extension OktaContracts4.Api.V1.Meta.Schemas: HTTP.Interface {}
