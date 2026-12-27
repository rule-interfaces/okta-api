import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Okta_Types

extension OktaContracts3.Api.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Domains: Domains.Interface, Sendable {
        public protocol Interface {
            var certificate: OktaContracts3.Api.V1.Domains.Certificate { get }
            func get() async throws(Okta.Failure) -> Okta.DomainListResponse
            func create(_ request: OktaContracts3.Api.V1.Domains.Request.Create) async throws(Okta.Failure) -> Okta.DomainResponse
            func get(domainId: String) async throws(Okta.Failure) -> Okta.DomainResponse
            func replace(domainId: String, _ request: OktaContracts3.Api.V1.Domains.Request.Replace) async throws(Okta.Failure) -> Okta.DomainResponse
            func delete(domainId: String) async throws(Okta.Failure)
            func verify(domainId: String) async throws(Okta.Failure) -> Okta.DomainResponse
        }
    }
}

extension OktaContracts3.Api.V1.Domains: HTTP.Interface {}

extension OktaContracts3.Api.V1.Domains.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/domains"
    }
}

extension OktaContracts3.Api.V1.Domains.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/domains"
        HTTP.Body.json(OktaContracts3.Api.V1.Domains.Request.Create.self)
    }
}

extension OktaContracts3.Api.V1.Domains.GetDomainId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/domains"
        \.domainId
    }
}

extension OktaContracts3.Api.V1.Domains.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/domains"
        \.domainId
        HTTP.Body.json(OktaContracts3.Api.V1.Domains.Request.Replace.self)
    }
}

extension OktaContracts3.Api.V1.Domains.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/domains"
        \.domainId
    }
}

extension OktaContracts3.Api.V1.Domains.Verify: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/domains"
        \.domainId
        "verify"
    }
}

extension OktaContracts3.Api.V1.Domains {
    public enum Request {}
}

extension OktaContracts3.Api.V1.Domains.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("certificateSourceType")
        public var certificateSourceType: OktaContracts3.Api.V1.Domains.Request.Create.CertificateSourceType
        public var domain: String

        public init(certificateSourceType: OktaContracts3.Api.V1.Domains.Request.Create.CertificateSourceType, domain: String) {
            self.certificateSourceType = certificateSourceType
            self.domain = domain
        }
    }
}

extension OktaContracts3.Api.V1.Domains.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("brandId")
        public var brandId: String

        public init(brandId: String) {
            self.brandId = brandId
        }
    }
}

extension OktaContracts3.Api.V1.Domains.Request.Create.CertificateSourceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MANUAL": .manual
            case "OKTA_MANAGED": .oktaManaged
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .manual: "MANUAL"
        case .oktaManaged: "OKTA_MANAGED"
        case .other(let value): value
        }
    }
}

extension OktaContracts3.Api.V1.Domains.Request.Create {
    public enum CertificateSourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case manual
        case oktaManaged
        case other(String)
    }
}
