public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts3.Api.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Iam: Iam.Interface, Sendable {
        public protocol Interface {
            var assignees: OktaContracts3.Api.V1.Iam.Assignees { get }
            var governance: OktaContracts3.Api.V1.Iam.Governance { get }
            var resourceSets: OktaContracts3.Api.V1.Iam.ResourceSets { get }
            var roles: OktaContracts3.Api.V1.Iam.Roles { get }
        }
    }
}

extension OktaContracts3.Api.V1.Iam: HTTP.Interface {}
