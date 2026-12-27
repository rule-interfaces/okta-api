public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Okta_Types
public import Okta_Types_1
public import Okta_Types_2

extension OktaContracts3.Api.V1.Iam.Governance {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bundles: Bundles.Interface, Sendable {
        public protocol Interface {
            var entitlements: OktaContracts3.Api.V1.Iam.Governance.Bundles.Entitlements { get }
            func get(_ query: OktaContracts3.Api.V1.Iam.Governance.Bundles.Request.GetQuery) async throws(Okta.Failure) -> Okta.GovernanceBundlesResponse
            func create(_ request: OktaContracts3.Api.V1.Iam.Governance.Bundles.Request.Create) async throws(Okta.Failure) -> Okta.GovernanceBundle
            func get(bundleId: String) async throws(Okta.Failure) -> Okta.GovernanceBundle
            func replace(bundleId: String, _ request: OktaContracts3.Api.V1.Iam.Governance.Bundles.Request.Replace) async throws(Okta.Failure) -> Okta.GovernanceBundle
            func delete(bundleId: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts3.Api.V1.Iam.Governance.Bundles: HTTP.Interface {}

extension OktaContracts3.Api.V1.Iam.Governance.Bundles.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/iam/governance/bundles"
        HTTP.Query.form(OktaContracts3.Api.V1.Iam.Governance.Bundles.Request.GetQuery.self)
    }
}

extension OktaContracts3.Api.V1.Iam.Governance.Bundles.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/iam/governance/bundles"
        HTTP.Body.json(OktaContracts3.Api.V1.Iam.Governance.Bundles.Request.Create.self)
    }
}

extension OktaContracts3.Api.V1.Iam.Governance.Bundles.GetBundleId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/iam/governance/bundles"
        \.bundleId
    }
}

extension OktaContracts3.Api.V1.Iam.Governance.Bundles.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/iam/governance/bundles"
        \.bundleId
        HTTP.Body.json(OktaContracts3.Api.V1.Iam.Governance.Bundles.Request.Replace.self)
    }
}

extension OktaContracts3.Api.V1.Iam.Governance.Bundles.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/iam/governance/bundles"
        \.bundleId
    }
}

extension OktaContracts3.Api.V1.Iam.Governance.Bundles {
    public enum Request {}
}

extension OktaContracts3.Api.V1.Iam.Governance.Bundles.Request {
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

extension OktaContracts3.Api.V1.Iam.Governance.Bundles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var entitlements: [Okta.IAMBundleEntitlement]?
        public var name: String?

        public init(description: String? = nil, entitlements: [Okta.IAMBundleEntitlement]? = nil, name: String? = nil) {
            self.description = description
            self.entitlements = entitlements
            self.name = name
        }
    }
}

extension OktaContracts3.Api.V1.Iam.Governance.Bundles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var entitlements: [Okta.IAMBundleEntitlement]?
        public var name: String?

        public init(description: String? = nil, entitlements: [Okta.IAMBundleEntitlement]? = nil, name: String? = nil) {
            self.description = description
            self.entitlements = entitlements
            self.name = name
        }
    }
}
