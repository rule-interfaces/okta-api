import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Okta_Types
public import Okta_Types_1
public import Okta_Types_2

extension OktaContracts1.Api.V1.Authenticators {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Aaguids: Aaguids.Interface, Sendable {
        public protocol Interface {
            func list(authenticatorId: String) async throws(Okta.Failure) -> [Okta.CustomAAGUIDResponseObject]
            func create(authenticatorId: String, _ request: OktaContracts1.Api.V1.Authenticators.Aaguids.Request.Create) async throws(Okta.Failure) -> Okta.CustomAAGUIDResponseObject
            func get(authenticatorId: String, aaguid: String) async throws(Okta.Failure) -> Okta.CustomAAGUIDResponseObject
            func replace(authenticatorId: String, aaguid: String, _ request: OktaContracts1.Api.V1.Authenticators.Aaguids.Request.Replace) async throws(Okta.Failure) -> Okta.CustomAAGUIDResponseObject
            func update(authenticatorId: String, aaguid: String, _ request: OktaContracts1.Api.V1.Authenticators.Aaguids.Request.Update) async throws(Okta.Failure) -> Okta.CustomAAGUIDResponseObject
            func delete(authenticatorId: String, aaguid: String) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts1.Api.V1.Authenticators.Aaguids: HTTP.Interface {}

extension OktaContracts1.Api.V1.Authenticators.Aaguids.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/authenticators"
        \.authenticatorId
        "aaguids"
    }
}

extension OktaContracts1.Api.V1.Authenticators.Aaguids.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/authenticators"
        \.authenticatorId
        "aaguids"
        HTTP.Body.json(OktaContracts1.Api.V1.Authenticators.Aaguids.Request.Create.self)
    }
}

extension OktaContracts1.Api.V1.Authenticators.Aaguids.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/authenticators"
        \.authenticatorId
        "aaguids"
        \.aaguid
    }
}

extension OktaContracts1.Api.V1.Authenticators.Aaguids.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/authenticators"
        \.authenticatorId
        "aaguids"
        \.aaguid
        HTTP.Body.json(OktaContracts1.Api.V1.Authenticators.Aaguids.Request.Replace.self)
    }
}

extension OktaContracts1.Api.V1.Authenticators.Aaguids.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/authenticators"
        \.authenticatorId
        "aaguids"
        \.aaguid
        HTTP.Body.json(OktaContracts1.Api.V1.Authenticators.Aaguids.Request.Update.self, type: "application", subtype: "merge-patch+json")
    }
}

extension OktaContracts1.Api.V1.Authenticators.Aaguids.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/authenticators"
        \.authenticatorId
        "aaguids"
        \.aaguid
    }
}

extension OktaContracts1.Api.V1.Authenticators.Aaguids {
    public enum Request {}
}

extension OktaContracts1.Api.V1.Authenticators.Aaguids.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var aaguid: String?
        @Named("attestationRootCertificates")
        public var attestationRootCertificates: [OktaContracts1.Api.V1.Authenticators.Aaguids.Request.Create.AttestationRootCertificates]?
        @Named("authenticatorCharacteristics")
        public var authenticatorCharacteristics: Okta.AAGUIDAuthenticatorCharacteristics?

        public init(
            aaguid: String? = nil,
            attestationRootCertificates: [OktaContracts1.Api.V1.Authenticators.Aaguids.Request.Create.AttestationRootCertificates]? = nil,
            authenticatorCharacteristics: Okta.AAGUIDAuthenticatorCharacteristics? = nil
        ) {
            self.aaguid = aaguid
            self.attestationRootCertificates = attestationRootCertificates
            self.authenticatorCharacteristics = authenticatorCharacteristics
        }
    }
}

extension OktaContracts1.Api.V1.Authenticators.Aaguids.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("attestationRootCertificates")
        public var attestationRootCertificates: [OktaContracts1.Api.V1.Authenticators.Aaguids.Request.Replace.AttestationRootCertificates]?
        @Named("authenticatorCharacteristics")
        public var authenticatorCharacteristics: Okta.AAGUIDAuthenticatorCharacteristics?
        public var name: String?

        public init(
            attestationRootCertificates: [OktaContracts1.Api.V1.Authenticators.Aaguids.Request.Replace.AttestationRootCertificates]? = nil,
            authenticatorCharacteristics: Okta.AAGUIDAuthenticatorCharacteristics? = nil,
            name: String? = nil
        ) {
            self.attestationRootCertificates = attestationRootCertificates
            self.authenticatorCharacteristics = authenticatorCharacteristics
            self.name = name
        }
    }
}

extension OktaContracts1.Api.V1.Authenticators.Aaguids.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("attestationRootCertificates")
        public var attestationRootCertificates: [OktaContracts1.Api.V1.Authenticators.Aaguids.Request.Update.AttestationRootCertificates]?
        @Named("authenticatorCharacteristics")
        public var authenticatorCharacteristics: Okta.AAGUIDAuthenticatorCharacteristics?
        public var name: String?

        public init(
            attestationRootCertificates: [OktaContracts1.Api.V1.Authenticators.Aaguids.Request.Update.AttestationRootCertificates]? = nil,
            authenticatorCharacteristics: Okta.AAGUIDAuthenticatorCharacteristics? = nil,
            name: String? = nil
        ) {
            self.attestationRootCertificates = attestationRootCertificates
            self.authenticatorCharacteristics = authenticatorCharacteristics
            self.name = name
        }
    }
}

extension OktaContracts1.Api.V1.Authenticators.Aaguids.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttestationRootCertificates: Hashable, Sendable, JSON.Coded {
        public var x5c: String?

        public init(x5c: String? = nil) {
            self.x5c = x5c
        }
    }
}

extension OktaContracts1.Api.V1.Authenticators.Aaguids.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttestationRootCertificates: Hashable, Sendable, JSON.Coded {
        public var x5c: String?

        public init(x5c: String? = nil) {
            self.x5c = x5c
        }
    }
}

extension OktaContracts1.Api.V1.Authenticators.Aaguids.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttestationRootCertificates: Hashable, Sendable, JSON.Coded {
        public var x5c: String?

        public init(x5c: String? = nil) {
            self.x5c = x5c
        }
    }
}
