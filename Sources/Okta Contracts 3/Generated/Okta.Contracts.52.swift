public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts3.Api.V1.Iam {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Governance: Governance.Interface, Sendable {
        public protocol Interface {
            var bundles: OktaContracts3.Api.V1.Iam.Governance.Bundles { get }
            var optIn: OktaContracts3.Api.V1.Iam.Governance.OptIn { get }
            var optOut: OktaContracts3.Api.V1.Iam.Governance.OptOut { get }
        }
    }
}

extension OktaContracts3.Api.V1.Iam.Governance: HTTP.Interface {}
