public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts3.Api.V1.Iam {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Assignees: Assignees.Interface, Sendable {
        public protocol Interface {
            var users: OktaContracts3.Api.V1.Iam.Assignees.Users { get }
        }
    }
}

extension OktaContracts3.Api.V1.Iam.Assignees: HTTP.Interface {}
