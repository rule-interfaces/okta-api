import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogIpServiceCategory: Hashable, Sendable, JSON.Coded {
        @Named("isAnonymous")
        public var isAnonymous: Bool?
        public var `operator`: String?
        public var type: Okta.LogIpServiceCategory.TypeValue?

        public init(isAnonymous: Bool? = nil, operator: String? = nil, type: Okta.LogIpServiceCategory.TypeValue? = nil) {
            self.isAnonymous = isAnonymous
            self.`operator` = `operator`
            self.type = type
        }
    }
}

extension Okta.LogIpServiceCategory.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "VPN": .vpn
            case "Proxy": .proxy
            case "Tor": .tor
            case "Residential Proxy": .residentialProxy
            case "Blockchain VPN": .blockchainVpn
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .vpn: "VPN"
        case .proxy: "Proxy"
        case .tor: "Tor"
        case .residentialProxy: "Residential Proxy"
        case .blockchainVpn: "Blockchain VPN"
        case .other(let value): value
        }
    }
}

extension Okta.LogIpServiceCategory {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case vpn
        case proxy
        case tor
        case residentialProxy
        case blockchainVpn
        case other(String)
    }
}
