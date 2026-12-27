public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Okta_Types
public import Okta_Types_1

extension OktaContracts3.Api.V1.Directories.Groups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Modify: Modify.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(appInstanceId: String, _ request: OktaContracts3.Api.V1.Directories.Groups.Modify.RequestValues.CallAsFunction) async throws(Okta.Failure)
        }
    }
}

extension OktaContracts3.Api.V1.Directories.Groups.Modify: HTTP.Interface {}

extension OktaContracts3.Api.V1.Directories.Groups.Modify.Run: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/directories"
        \.appInstanceId
        "groups/modify"
        HTTP.Body.json(OktaContracts3.Api.V1.Directories.Groups.Modify.RequestValues.CallAsFunction.self)
    }
}

extension OktaContracts3.Api.V1.Directories.Groups.Modify {
    public enum RequestValues {}
}

extension OktaContracts3.Api.V1.Directories.Groups.Modify.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var parameters: Okta.Parameters

        public init(id: String, parameters: Okta.Parameters) {
            self.id = id
            self.parameters = parameters
        }
    }
}
