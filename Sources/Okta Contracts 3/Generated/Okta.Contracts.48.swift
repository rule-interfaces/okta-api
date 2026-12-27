public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Okta_Types
public import Okta_Types_2

extension OktaContracts3.Api.V1.Iam.Governance.Bundles {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Entitlements: Entitlements.Interface, Sendable {
        public protocol Interface {
            var values: OktaContracts3.Api.V1.Iam.Governance.Bundles.Entitlements.Values { get }
            func get(bundleId: String, _ query: OktaContracts3.Api.V1.Iam.Governance.Bundles.Entitlements.Request.GetQuery) async throws(Okta.Failure) -> Okta.BundleEntitlementsResponse
        }
    }
}

extension OktaContracts3.Api.V1.Iam.Governance.Bundles.Entitlements: HTTP.Interface {}

extension OktaContracts3.Api.V1.Iam.Governance.Bundles.Entitlements.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/iam/governance/bundles"
        \.bundleId
        "entitlements"
        HTTP.Query.form(OktaContracts3.Api.V1.Iam.Governance.Bundles.Entitlements.Request.GetQuery.self)
    }
}

extension OktaContracts3.Api.V1.Iam.Governance.Bundles.Entitlements {
    public enum Request {}
}

extension OktaContracts3.Api.V1.Iam.Governance.Bundles.Entitlements.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var after: String?
        public var limit: Int64?

        public init(after: String? = nil, limit: Int64? = nil) {
            self.after = after
            self.limit = limit
        }
    }
}
