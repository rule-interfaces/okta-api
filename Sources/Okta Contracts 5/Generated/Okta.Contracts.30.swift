public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts5.Api.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Templates: Templates.Interface, Sendable {
        public protocol Interface {
            var sms: OktaContracts5.Api.V1.Templates.Sms { get }
        }
    }
}

extension OktaContracts5.Api.V1.Templates: HTTP.Interface {}
