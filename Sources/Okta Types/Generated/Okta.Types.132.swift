public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Okta_Types_1
public import Okta_Types_2

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnhancedDynamicNetworkZone: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: Okta.EnhancedDynamicNetworkZone.TypeValue
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var status: Okta.EnhancedDynamicNetworkZone.Status?
        public var system: Bool?
        public var usage: Okta.EnhancedDynamicNetworkZone.Usage?
        @Named("_links")
        public var links: Okta.LinksSelfAndLifecycle?
        public var asns: Okta.EnhancedDynamicNetworkZone.Asns?
        public var locations: Okta.EnhancedDynamicNetworkZone.Locations?
        @Named("ipServiceCategories")
        public var ipServiceCategories: Okta.EnhancedDynamicNetworkZone.IpServiceCategories?

        public init(
            name: String,
            type: Okta.EnhancedDynamicNetworkZone.TypeValue,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            status: Okta.EnhancedDynamicNetworkZone.Status? = nil,
            system: Bool? = nil,
            usage: Okta.EnhancedDynamicNetworkZone.Usage? = nil,
            links: Okta.LinksSelfAndLifecycle? = nil,
            asns: Okta.EnhancedDynamicNetworkZone.Asns? = nil,
            locations: Okta.EnhancedDynamicNetworkZone.Locations? = nil,
            ipServiceCategories: Okta.EnhancedDynamicNetworkZone.IpServiceCategories? = nil
        ) {
            self.name = name
            self.type = type
            self.created = created
            self.id = id
            self.lastUpdated = lastUpdated
            self.status = status
            self.system = system
            self.usage = usage
            self.links = links
            self.asns = asns
            self.locations = locations
            self.ipServiceCategories = ipServiceCategories
        }
    }
}

extension Okta.EnhancedDynamicNetworkZone.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "INACTIVE": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .inactive: "INACTIVE"
        case .other(let value): value
        }
    }
}

extension Okta.EnhancedDynamicNetworkZone.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DYNAMIC": .dynamic
            case "IP": .ip
            case "DYNAMIC_V2": .dynamicV2
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dynamic: "DYNAMIC"
        case .ip: "IP"
        case .dynamicV2: "DYNAMIC_V2"
        case .other(let value): value
        }
    }
}

extension Okta.EnhancedDynamicNetworkZone.Usage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BLOCKLIST": .blocklist
            case "POLICY": .policy
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .blocklist: "BLOCKLIST"
        case .policy: "POLICY"
        case .other(let value): value
        }
    }
}

extension Okta.EnhancedDynamicNetworkZone.IpServiceCategories.Include {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ABCPROXY_PROXY": .abcproxyProxy
            case "ALL_ANONYMIZERS": .allAnonymizers
            case "ALL_ANONYMIZERS_EXCEPT_TOR": .allAnonymizersExceptTor
            case "ALL_IP_SERVICES": .allIpServices
            case "ALL_PROXIES_VPNS": .allProxiesVpns
            case "ANONYMIZER_TOR": .anonymizerTor
            case "APPLE_ICLOUD_RELAY_PROXY": .appleIcloudRelayProxy
            case "ASTRILL_VPN": .astrillVpn
            case "AVAST_VPN": .avastVpn
            case "BIGMAMA_PROXY": .bigmamaProxy
            case "CYBERGHOST_VPN": .cyberghostVpn
            case "DATAIMPULSE_PROXY": .dataimpulseProxy
            case "EXPRESS_VPN": .expressVpn
            case "FACELESS_PROXY": .facelessProxy
            case "FROXY_PROXY": .froxyProxy
            case "GEONODE_PROXY": .geonodeProxy
            case "GLOBALPROTECT_VPN": .globalprotectVpn
            case "GOOGLE_VPN": .googleVpn
            case "IPCOLA_PROXY": .ipcolaProxy
            case "IPIDEA_PROXY": .ipideaProxy
            case "IPROXYSHOP_PROXY": .iproxyshopProxy
            case "LUMINATI_PROXY": .luminatiProxy
            case "MULLVAD_VPN": .mullvadVpn
            case "NETNUT_PROXY": .netnutProxy
            case "NEXUS_PROXY": .nexusProxy
            case "NORD_VPN": .nordVpn
            case "OCULUS_PROXY": .oculusProxy
            case "OXYLABS_PROXY": .oxylabsProxy
            case "PIA_VPN": .piaVpn
            case "PROXYRACK_PROXY": .proxyrackProxy
            case "SAMSUNG_VPN": .samsungVpn
            case "SPACEPROXIES_PROXY": .spaceproxiesProxy
            case "SURFSHARK_VPN": .surfsharkVpn
            case "SYMANTEC_VPN": .symantecVpn
            case "TRENDMICRO_VPN": .trendmicroVpn
            case "ULTRASURF_VPN": .ultrasurfVpn
            case "WARP_VPN": .warpVpn
            case "YILU_PROXY": .yiluProxy
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .abcproxyProxy: "ABCPROXY_PROXY"
        case .allAnonymizers: "ALL_ANONYMIZERS"
        case .allAnonymizersExceptTor: "ALL_ANONYMIZERS_EXCEPT_TOR"
        case .allIpServices: "ALL_IP_SERVICES"
        case .allProxiesVpns: "ALL_PROXIES_VPNS"
        case .anonymizerTor: "ANONYMIZER_TOR"
        case .appleIcloudRelayProxy: "APPLE_ICLOUD_RELAY_PROXY"
        case .astrillVpn: "ASTRILL_VPN"
        case .avastVpn: "AVAST_VPN"
        case .bigmamaProxy: "BIGMAMA_PROXY"
        case .cyberghostVpn: "CYBERGHOST_VPN"
        case .dataimpulseProxy: "DATAIMPULSE_PROXY"
        case .expressVpn: "EXPRESS_VPN"
        case .facelessProxy: "FACELESS_PROXY"
        case .froxyProxy: "FROXY_PROXY"
        case .geonodeProxy: "GEONODE_PROXY"
        case .globalprotectVpn: "GLOBALPROTECT_VPN"
        case .googleVpn: "GOOGLE_VPN"
        case .ipcolaProxy: "IPCOLA_PROXY"
        case .ipideaProxy: "IPIDEA_PROXY"
        case .iproxyshopProxy: "IPROXYSHOP_PROXY"
        case .luminatiProxy: "LUMINATI_PROXY"
        case .mullvadVpn: "MULLVAD_VPN"
        case .netnutProxy: "NETNUT_PROXY"
        case .nexusProxy: "NEXUS_PROXY"
        case .nordVpn: "NORD_VPN"
        case .oculusProxy: "OCULUS_PROXY"
        case .oxylabsProxy: "OXYLABS_PROXY"
        case .piaVpn: "PIA_VPN"
        case .proxyrackProxy: "PROXYRACK_PROXY"
        case .samsungVpn: "SAMSUNG_VPN"
        case .spaceproxiesProxy: "SPACEPROXIES_PROXY"
        case .surfsharkVpn: "SURFSHARK_VPN"
        case .symantecVpn: "SYMANTEC_VPN"
        case .trendmicroVpn: "TRENDMICRO_VPN"
        case .ultrasurfVpn: "ULTRASURF_VPN"
        case .warpVpn: "WARP_VPN"
        case .yiluProxy: "YILU_PROXY"
        case .other(let value): value
        }
    }
}

extension Okta.EnhancedDynamicNetworkZone.IpServiceCategories.Exclude {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ABCPROXY_PROXY": .abcproxyProxy
            case "ALL_ANONYMIZERS": .allAnonymizers
            case "ALL_ANONYMIZERS_EXCEPT_TOR": .allAnonymizersExceptTor
            case "ALL_IP_SERVICES": .allIpServices
            case "ALL_PROXIES_VPNS": .allProxiesVpns
            case "ANONYMIZER_TOR": .anonymizerTor
            case "APPLE_ICLOUD_RELAY_PROXY": .appleIcloudRelayProxy
            case "ASTRILL_VPN": .astrillVpn
            case "AVAST_VPN": .avastVpn
            case "BIGMAMA_PROXY": .bigmamaProxy
            case "CYBERGHOST_VPN": .cyberghostVpn
            case "DATAIMPULSE_PROXY": .dataimpulseProxy
            case "EXPRESS_VPN": .expressVpn
            case "FACELESS_PROXY": .facelessProxy
            case "FROXY_PROXY": .froxyProxy
            case "GEONODE_PROXY": .geonodeProxy
            case "GLOBALPROTECT_VPN": .globalprotectVpn
            case "GOOGLE_VPN": .googleVpn
            case "IPCOLA_PROXY": .ipcolaProxy
            case "IPIDEA_PROXY": .ipideaProxy
            case "IPROXYSHOP_PROXY": .iproxyshopProxy
            case "LUMINATI_PROXY": .luminatiProxy
            case "MULLVAD_VPN": .mullvadVpn
            case "NETNUT_PROXY": .netnutProxy
            case "NEXUS_PROXY": .nexusProxy
            case "NORD_VPN": .nordVpn
            case "OCULUS_PROXY": .oculusProxy
            case "OXYLABS_PROXY": .oxylabsProxy
            case "PIA_VPN": .piaVpn
            case "PROXYRACK_PROXY": .proxyrackProxy
            case "SAMSUNG_VPN": .samsungVpn
            case "SPACEPROXIES_PROXY": .spaceproxiesProxy
            case "SURFSHARK_VPN": .surfsharkVpn
            case "SYMANTEC_VPN": .symantecVpn
            case "TRENDMICRO_VPN": .trendmicroVpn
            case "ULTRASURF_VPN": .ultrasurfVpn
            case "WARP_VPN": .warpVpn
            case "YILU_PROXY": .yiluProxy
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .abcproxyProxy: "ABCPROXY_PROXY"
        case .allAnonymizers: "ALL_ANONYMIZERS"
        case .allAnonymizersExceptTor: "ALL_ANONYMIZERS_EXCEPT_TOR"
        case .allIpServices: "ALL_IP_SERVICES"
        case .allProxiesVpns: "ALL_PROXIES_VPNS"
        case .anonymizerTor: "ANONYMIZER_TOR"
        case .appleIcloudRelayProxy: "APPLE_ICLOUD_RELAY_PROXY"
        case .astrillVpn: "ASTRILL_VPN"
        case .avastVpn: "AVAST_VPN"
        case .bigmamaProxy: "BIGMAMA_PROXY"
        case .cyberghostVpn: "CYBERGHOST_VPN"
        case .dataimpulseProxy: "DATAIMPULSE_PROXY"
        case .expressVpn: "EXPRESS_VPN"
        case .facelessProxy: "FACELESS_PROXY"
        case .froxyProxy: "FROXY_PROXY"
        case .geonodeProxy: "GEONODE_PROXY"
        case .globalprotectVpn: "GLOBALPROTECT_VPN"
        case .googleVpn: "GOOGLE_VPN"
        case .ipcolaProxy: "IPCOLA_PROXY"
        case .ipideaProxy: "IPIDEA_PROXY"
        case .iproxyshopProxy: "IPROXYSHOP_PROXY"
        case .luminatiProxy: "LUMINATI_PROXY"
        case .mullvadVpn: "MULLVAD_VPN"
        case .netnutProxy: "NETNUT_PROXY"
        case .nexusProxy: "NEXUS_PROXY"
        case .nordVpn: "NORD_VPN"
        case .oculusProxy: "OCULUS_PROXY"
        case .oxylabsProxy: "OXYLABS_PROXY"
        case .piaVpn: "PIA_VPN"
        case .proxyrackProxy: "PROXYRACK_PROXY"
        case .samsungVpn: "SAMSUNG_VPN"
        case .spaceproxiesProxy: "SPACEPROXIES_PROXY"
        case .surfsharkVpn: "SURFSHARK_VPN"
        case .symantecVpn: "SYMANTEC_VPN"
        case .trendmicroVpn: "TRENDMICRO_VPN"
        case .ultrasurfVpn: "ULTRASURF_VPN"
        case .warpVpn: "WARP_VPN"
        case .yiluProxy: "YILU_PROXY"
        case .other(let value): value
        }
    }
}

extension Okta.EnhancedDynamicNetworkZone.IpServiceCategories {
    public enum Include: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case abcproxyProxy
        case allAnonymizers
        case allAnonymizersExceptTor
        case allIpServices
        case allProxiesVpns
        case anonymizerTor
        case appleIcloudRelayProxy
        case astrillVpn
        case avastVpn
        case bigmamaProxy
        case cyberghostVpn
        case dataimpulseProxy
        case expressVpn
        case facelessProxy
        case froxyProxy
        case geonodeProxy
        case globalprotectVpn
        case googleVpn
        case ipcolaProxy
        case ipideaProxy
        case iproxyshopProxy
        case luminatiProxy
        case mullvadVpn
        case netnutProxy
        case nexusProxy
        case nordVpn
        case oculusProxy
        case oxylabsProxy
        case piaVpn
        case proxyrackProxy
        case samsungVpn
        case spaceproxiesProxy
        case surfsharkVpn
        case symantecVpn
        case trendmicroVpn
        case ultrasurfVpn
        case warpVpn
        case yiluProxy
        case other(String)
    }
}

extension Okta.EnhancedDynamicNetworkZone.IpServiceCategories {
    public enum Exclude: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case abcproxyProxy
        case allAnonymizers
        case allAnonymizersExceptTor
        case allIpServices
        case allProxiesVpns
        case anonymizerTor
        case appleIcloudRelayProxy
        case astrillVpn
        case avastVpn
        case bigmamaProxy
        case cyberghostVpn
        case dataimpulseProxy
        case expressVpn
        case facelessProxy
        case froxyProxy
        case geonodeProxy
        case globalprotectVpn
        case googleVpn
        case ipcolaProxy
        case ipideaProxy
        case iproxyshopProxy
        case luminatiProxy
        case mullvadVpn
        case netnutProxy
        case nexusProxy
        case nordVpn
        case oculusProxy
        case oxylabsProxy
        case piaVpn
        case proxyrackProxy
        case samsungVpn
        case spaceproxiesProxy
        case surfsharkVpn
        case symantecVpn
        case trendmicroVpn
        case ultrasurfVpn
        case warpVpn
        case yiluProxy
        case other(String)
    }
}

extension Okta.EnhancedDynamicNetworkZone {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}

extension Okta.EnhancedDynamicNetworkZone {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dynamic
        case ip
        case dynamicV2
        case other(String)
    }
}

extension Okta.EnhancedDynamicNetworkZone {
    public enum Usage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case blocklist
        case policy
        case other(String)
    }
}

extension Okta.EnhancedDynamicNetworkZone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Asns: Hashable, Sendable, JSON.Coded {
        public var include: [String]?
        public var exclude: [String]?

        public init(include: [String]? = nil, exclude: [String]? = nil) {
            self.include = include
            self.exclude = exclude
        }
    }
}

extension Okta.EnhancedDynamicNetworkZone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Locations: Hashable, Sendable, JSON.Coded {
        public var include: [Okta.NetworkZoneLocation]?
        public var exclude: [Okta.NetworkZoneLocation]?

        public init(include: [Okta.NetworkZoneLocation]? = nil, exclude: [Okta.NetworkZoneLocation]? = nil) {
            self.include = include
            self.exclude = exclude
        }
    }
}

extension Okta.EnhancedDynamicNetworkZone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IpServiceCategories: Hashable, Sendable, JSON.Coded {
        public var include: [Okta.EnhancedDynamicNetworkZone.IpServiceCategories.Include]?
        public var exclude: [Okta.EnhancedDynamicNetworkZone.IpServiceCategories.Exclude]?

        public init(include: [Okta.EnhancedDynamicNetworkZone.IpServiceCategories.Include]? = nil, exclude: [Okta.EnhancedDynamicNetworkZone.IpServiceCategories.Exclude]? = nil) {
            self.include = include
            self.exclude = exclude
        }
    }
}
