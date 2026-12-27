public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts3.Api.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Directories: Directories.Interface, Sendable {
        public protocol Interface {
            var groups: OktaContracts3.Api.V1.Directories.Groups { get }
        }
    }
}

extension OktaContracts3.Api.V1.Directories: HTTP.Interface {}
