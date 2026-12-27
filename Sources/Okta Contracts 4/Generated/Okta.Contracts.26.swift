public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts4.Api.V1.Meta.Schemas {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Apps: Apps.Interface, Sendable {
        public protocol Interface {
            var `default`: OktaContracts4.Api.V1.Meta.Schemas.Apps.Default { get }
        }
    }
}

extension OktaContracts4.Api.V1.Meta.Schemas.Apps: HTTP.Interface {}
