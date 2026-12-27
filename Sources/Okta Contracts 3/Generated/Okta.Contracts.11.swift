public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts3.Api.V1.Directories {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Groups: Groups.Interface, Sendable {
        public protocol Interface {
            var modify: OktaContracts3.Api.V1.Directories.Groups.Modify { get }
            var query: OktaContracts3.Api.V1.Directories.Groups.Query { get }
        }
    }
}

extension OktaContracts3.Api.V1.Directories.Groups: HTTP.Interface {}
