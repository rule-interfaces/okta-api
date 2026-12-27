import Coder_Macros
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

extension OktaContracts4.Api.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Mappings: Mappings.Interface, Sendable {
        public protocol Interface {
            func list(_ query: OktaContracts4.Api.V1.Mappings.Request.ListQuery) async throws(Okta.Failure) -> [Okta.ListProfileMappings]
            func get(mappingId: String) async throws(Okta.Failure) -> Okta.ProfileMapping
            func update(mappingId: String, _ request: OktaContracts4.Api.V1.Mappings.Request.Update) async throws(Okta.Failure) -> Okta.ProfileMapping
        }
    }
}

extension OktaContracts4.Api.V1.Mappings: HTTP.Interface {}

extension OktaContracts4.Api.V1.Mappings.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/mappings"
        HTTP.Query.form(OktaContracts4.Api.V1.Mappings.Request.ListQuery.self)
    }
}

extension OktaContracts4.Api.V1.Mappings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/mappings"
        \.mappingId
    }
}

extension OktaContracts4.Api.V1.Mappings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/mappings"
        \.mappingId
        HTTP.Body.json(OktaContracts4.Api.V1.Mappings.Request.Update.self)
    }
}

extension OktaContracts4.Api.V1.Mappings {
    public enum Request {}
}

extension OktaContracts4.Api.V1.Mappings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var after: String?
        public var limit: Int32?
        @Named("sourceId")
        public var sourceId: String?
        @Named("targetId")
        public var targetId: String?

        public init(after: String? = nil, limit: Int32? = nil, sourceId: String? = nil, targetId: String? = nil) {
            self.after = after
            self.limit = limit
            self.sourceId = sourceId
            self.targetId = targetId
        }
    }
}

extension OktaContracts4.Api.V1.Mappings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var properties: Okta.ProfileMappingProperty

        public init(properties: Okta.ProfileMappingProperty) {
            self.properties = properties
        }
    }
}
