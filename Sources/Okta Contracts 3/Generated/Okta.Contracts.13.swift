import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Okta_Types

extension OktaContracts3.Api.V1.Domains {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Certificate: Certificate.Interface, Sendable {
        public protocol Interface {
            func replace(domainId: String, _ request: OktaContracts3.Api.V1.Domains.Certificate.Request.Replace) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts3.Api.V1.Domains.Certificate: HTTP.Interface {}

extension OktaContracts3.Api.V1.Domains.Certificate.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/domains"
        \.domainId
        "certificate"
        HTTP.Body.json(OktaContracts3.Api.V1.Domains.Certificate.Request.Replace.self)
    }
}

extension OktaContracts3.Api.V1.Domains.Certificate {
    public enum Request {}
}

extension OktaContracts3.Api.V1.Domains.Certificate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var certificate: String
        @Named("certificateChain")
        public var certificateChain: String
        @Named("privateKey")
        public var privateKey: String
        public let type: OktaContracts3.Api.V1.Domains.Certificate.Request.Replace.TypeValue

        public init(certificate: String, certificateChain: String, privateKey: String) {
            self.certificate = certificate
            self.certificateChain = certificateChain
            self.privateKey = privateKey
            self.type = .pem
        }

        private init(certificate: String, certificateChain: String, privateKey: String, type: OktaContracts3.Api.V1.Domains.Certificate.Request.Replace.TypeValue) {
            self.certificate = certificate
            self.certificateChain = certificateChain
            self.privateKey = privateKey
            self.type = type
        }
    }
}

extension OktaContracts3.Api.V1.Domains.Certificate.Request.Replace.TypeValue {
    public var description: String { rawValue }
}

extension OktaContracts3.Api.V1.Domains.Certificate.Request.Replace {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case pem = "PEM"
    }
}
