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
public import Okta_Types

extension OktaContracts1.Api.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AgentPools: AgentPools.Interface, Sendable {
        public protocol Interface {
            var updates: OktaContracts1.Api.V1.AgentPools.Updates { get }
            func list(_ query: OktaContracts1.Api.V1.AgentPools.Request.ListQuery) async throws(Okta.Failure) -> [Okta.AgentPool]
        }
    }
}

extension OktaContracts1.Api.V1.AgentPools: HTTP.Interface {}

extension OktaContracts1.Api.V1.AgentPools.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/agentPools"
        HTTP.Query.form(OktaContracts1.Api.V1.AgentPools.Request.ListQuery.self)
    }
}

extension OktaContracts1.Api.V1.AgentPools {
    public enum Request {}
}

extension OktaContracts1.Api.V1.AgentPools.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("limitPerPoolType")
        public var limitPerPoolType: Int64?
        @Named("poolType")
        public var poolType: OktaContracts1.Api.V1.AgentPools.Request.ListQuery.PoolType?
        public var after: String?

        public init(limitPerPoolType: Int64? = nil, poolType: OktaContracts1.Api.V1.AgentPools.Request.ListQuery.PoolType? = nil, after: String? = nil) {
            self.limitPerPoolType = limitPerPoolType
            self.poolType = poolType
            self.after = after
        }
    }
}

extension OktaContracts1.Api.V1.AgentPools.Request.ListQuery.PoolType {
    public var description: String { rawValue }
}

extension OktaContracts1.Api.V1.AgentPools.Request.ListQuery {
    public enum PoolType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ad = "AD"
        case iwa = "IWA"
        case ldap = "LDAP"
        case mfa = "MFA"
        case opp = "OPP"
        case rum = "RUM"
        case radius = "Radius"
    }
}
