public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OktaContracts4.Api.V1.Org {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OrgSettings: OrgSettings.Interface, Sendable {
        public protocol Interface {
            var thirdPartyAdminSetting: OktaContracts4.Api.V1.Org.OrgSettings.ThirdPartyAdminSetting { get }
        }
    }
}

extension OktaContracts4.Api.V1.Org.OrgSettings: HTTP.Interface {}
