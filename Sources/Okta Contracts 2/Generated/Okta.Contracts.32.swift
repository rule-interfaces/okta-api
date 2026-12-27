public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts2.Api.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BotProtection: BotProtection.Interface, Sendable {
        public protocol Interface {
            var configuration: OktaContracts2.Api.V1.BotProtection.Configuration { get }
        }
    }
}

extension OktaContracts2.Api.V1.BotProtection: HTTP.Interface {}
