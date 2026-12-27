import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface
public import Okta_Types

extension OktaContracts5.Api.V1.Users.Lifecycle {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Deactivate: Deactivate.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                userId: String,
                _ query: OktaContracts5.Api.V1.Users.Lifecycle.Deactivate.RequestValues.CallAsFunctionQuery,
                _ headers: OktaContracts5.Api.V1.Users.Lifecycle.Deactivate.RequestValues.CallAsFunctionHeaders
            ) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts5.Api.V1.Users.Lifecycle.Deactivate: HTTP.Interface {}

extension OktaContracts5.Api.V1.Users.Lifecycle.Deactivate.Run: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/users"
        \.userId
        "lifecycle/deactivate"
        HTTP.Query.form(OktaContracts5.Api.V1.Users.Lifecycle.Deactivate.RequestValues.CallAsFunctionQuery.self)
        HTTP.Header.record(OktaContracts5.Api.V1.Users.Lifecycle.Deactivate.RequestValues.CallAsFunctionHeaders.self)
    }
}

extension OktaContracts5.Api.V1.Users.Lifecycle.Deactivate {
    public enum RequestValues {}
}

extension OktaContracts5.Api.V1.Users.Lifecycle.Deactivate.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        @Named("sendEmail")
        public var sendEmail: Bool?

        public init(sendEmail: Bool? = nil) {
            self.sendEmail = sendEmail
        }
    }
}

extension OktaContracts5.Api.V1.Users.Lifecycle.Deactivate.RequestValues {
    public struct CallAsFunctionHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var prefer: String?

        public init(prefer: String? = nil) {
            self.prefer = prefer
        }
    }
}

extension OktaContracts5.Api.V1.Users.Lifecycle.Deactivate.RequestValues.CallAsFunctionHeaders {
    public static var names: [String] { ["Prefer"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(prefer: values.prefer)
    }

    public var values: Values { .init(prefer: prefer) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension OktaContracts5.Api.V1.Users.Lifecycle.Deactivate.RequestValues.CallAsFunctionHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Prefer")
        public var prefer: String?

        public init(prefer: String? = nil) {
            self.prefer = prefer
        }
    }
}
