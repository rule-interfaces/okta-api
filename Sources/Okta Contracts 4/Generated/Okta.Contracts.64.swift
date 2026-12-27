public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts4.Api.V1.Org {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            var autoAssignAdminAppSetting: OktaContracts4.Api.V1.Org.Settings.AutoAssignAdminAppSetting { get }
            var clientPrivilegesSetting: OktaContracts4.Api.V1.Org.Settings.ClientPrivilegesSetting { get }
        }
    }
}

extension OktaContracts4.Api.V1.Org.Settings: HTTP.Interface {}
