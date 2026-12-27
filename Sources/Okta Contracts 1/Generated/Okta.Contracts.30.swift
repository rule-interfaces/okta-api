public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts1.Api.V1.Apps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GroupPush: GroupPush.Interface, Sendable {
        public protocol Interface {
            var mappings: OktaContracts1.Api.V1.Apps.GroupPush.Mappings { get }
        }
    }
}

extension OktaContracts1.Api.V1.Apps.GroupPush: HTTP.Interface {}
