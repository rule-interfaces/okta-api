public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamConfigurationDelivery: Hashable, Sendable, JSON.Coded {
        public var endpointUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var method: Okta.StreamConfigurationDelivery.Method
        public var authorizationHeader: String?

        public init(endpointUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>, method: Okta.StreamConfigurationDelivery.Method, authorizationHeader: String? = nil) {
            self.endpointUrl = endpointUrl
            self.method = method
            self.authorizationHeader = authorizationHeader
        }
    }
}

extension Okta.StreamConfigurationDelivery.Method {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "https://schemas.openid.net/secevent/risc/delivery-method/push": .httpsSchemasOpenidNetSeceventRiscDeliveryMethodPush
            case "urn:ietf:rfc:8935": .urnIetfRfc8935
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .httpsSchemasOpenidNetSeceventRiscDeliveryMethodPush: "https://schemas.openid.net/secevent/risc/delivery-method/push"
        case .urnIetfRfc8935: "urn:ietf:rfc:8935"
        case .other(let value): value
        }
    }
}

extension Okta.StreamConfigurationDelivery {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case httpsSchemasOpenidNetSeceventRiscDeliveryMethodPush
        case urnIetfRfc8935
        case other(String)
    }
}
