public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface
public import Okta_Types

extension OktaContracts5.Api.V1.RealmAssignments.Lifecycle {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Deactivate: Deactivate.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(assignmentId: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts5.Api.V1.RealmAssignments.Lifecycle.Deactivate: HTTP.Interface {}

extension OktaContracts5.Api.V1.RealmAssignments.Lifecycle.Deactivate.Run: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/realm-assignments"
        \.assignmentId
        "lifecycle/deactivate"
    }
}
