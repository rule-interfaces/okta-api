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

extension OktaContracts3.Api.V1.Iam.Governance.Bundles.Entitlements {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Values: Values.Interface, Sendable {
        public protocol Interface {
            func get(
                bundleId: String,
                entitlementId: String,
                _ query: OktaContracts3.Api.V1.Iam.Governance.Bundles.Entitlements.Values.Request.GetQuery
            ) async throws(Okta.Failure) -> Okta.EntitlementValuesResponse
        }
    }
}

extension OktaContracts3.Api.V1.Iam.Governance.Bundles.Entitlements.Values: HTTP.Interface {}

extension OktaContracts3.Api.V1.Iam.Governance.Bundles.Entitlements.Values.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/iam/governance/bundles"
        \.bundleId
        "entitlements"
        \.entitlementId
        "values"
        HTTP.Query.form(OktaContracts3.Api.V1.Iam.Governance.Bundles.Entitlements.Values.Request.GetQuery.self)
    }
}

extension OktaContracts3.Api.V1.Iam.Governance.Bundles.Entitlements.Values {
    public enum Request {}
}

extension OktaContracts3.Api.V1.Iam.Governance.Bundles.Entitlements.Values.Request {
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
