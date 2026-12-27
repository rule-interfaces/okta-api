public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts5.Api.V1.RealmAssignments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Lifecycle: Lifecycle.Interface, Sendable {
        public protocol Interface {
            var activate: OktaContracts5.Api.V1.RealmAssignments.Lifecycle.Activate { get }
            var deactivate: OktaContracts5.Api.V1.RealmAssignments.Lifecycle.Deactivate { get }
        }
    }
}

extension OktaContracts5.Api.V1.RealmAssignments.Lifecycle: HTTP.Interface {}
