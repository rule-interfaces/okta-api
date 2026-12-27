public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Okta_Types
public import Okta_Types_2

extension OktaContracts3.Api.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Features: Features.Interface, Sendable {
        public protocol Interface {
            var dependencies: OktaContracts3.Api.V1.Features.Dependencies { get }
            var dependents: OktaContracts3.Api.V1.Features.Dependents { get }
            func list() async throws(Okta.Failure) -> [Okta.Feature]
            func get(featureId: String) async throws(Okta.Failure) -> Okta.Feature
            func update(featureId: String, lifecycle: String, _ query: OktaContracts3.Api.V1.Features.Request.UpdateQuery) async throws(Okta.Failure) -> Okta.Feature
        }
    }
}

extension OktaContracts3.Api.V1.Features: HTTP.Interface {}

extension OktaContracts3.Api.V1.Features.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/features"
    }
}

extension OktaContracts3.Api.V1.Features.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/features"
        \.featureId
    }
}

extension OktaContracts3.Api.V1.Features.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/features"
        \.featureId
        \.lifecycle
        HTTP.Query.form(OktaContracts3.Api.V1.Features.Request.UpdateQuery.self)
    }
}

extension OktaContracts3.Api.V1.Features {
    public enum Request {}
}

extension OktaContracts3.Api.V1.Features.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var mode: String?

        public init(mode: String? = nil) {
            self.mode = mode
        }
    }
}
