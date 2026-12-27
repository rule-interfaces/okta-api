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
    public struct RealmAssignmentOperationResponse: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var status: Okta.RealmAssignmentOperationResponse.Status
        public var type: String
        public var completed: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var started: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("assignmentOperation")
        public var assignmentOperation: Okta.RealmAssignmentOperationResponse.AssignmentOperation?
        @Named("numUserMoved")
        public var numUserMoved: Double?
        @Named("realmId")
        public var realmId: String?
        @Named("realmName")
        public var realmName: String?
        @Named("_links")
        public var links: Okta.LinksSelf?

        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            status: Okta.RealmAssignmentOperationResponse.Status,
            type: String,
            completed: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            started: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            assignmentOperation: Okta.RealmAssignmentOperationResponse.AssignmentOperation? = nil,
            numUserMoved: Double? = nil,
            realmId: String? = nil,
            realmName: String? = nil,
            links: Okta.LinksSelf? = nil
        ) {
            self.created = created
            self.id = id
            self.status = status
            self.type = type
            self.completed = completed
            self.started = started
            self.assignmentOperation = assignmentOperation
            self.numUserMoved = numUserMoved
            self.realmId = realmId
            self.realmName = realmName
            self.links = links
        }
    }
}

extension Okta.RealmAssignmentOperationResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COMPLETED": .completed
            case "SCHEDULED": .scheduled
            case "IN_PROGRESS": .inProgress
            case "FAILED": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .completed: "COMPLETED"
        case .scheduled: "SCHEDULED"
        case .inProgress: "IN_PROGRESS"
        case .failed: "FAILED"
        case .other(let value): value
        }
    }
}

extension Okta.RealmAssignmentOperationResponse.AssignmentOperation.Configuration.Actions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssignUserToRealm: Hashable, Sendable, JSON.Coded {
        @Named("realmId")
        public var realmId: String?

        public init(realmId: String? = nil) {
            self.realmId = realmId
        }
    }
}

extension Okta.RealmAssignmentOperationResponse.AssignmentOperation.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Actions: Hashable, Sendable, JSON.Coded {
        @Named("assignUserToRealm")
        public var assignUserToRealm: Okta.RealmAssignmentOperationResponse.AssignmentOperation.Configuration.Actions.AssignUserToRealm?

        public init(assignUserToRealm: Okta.RealmAssignmentOperationResponse.AssignmentOperation.Configuration.Actions.AssignUserToRealm? = nil) {
            self.assignUserToRealm = assignUserToRealm
        }
    }
}

extension Okta.RealmAssignmentOperationResponse.AssignmentOperation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Configuration: Hashable, Sendable, JSON.Coded {
        public var actions: Okta.RealmAssignmentOperationResponse.AssignmentOperation.Configuration.Actions?
        public var conditions: Okta.Conditions?
        public var id: String?
        public var name: String?

        public init(actions: Okta.RealmAssignmentOperationResponse.AssignmentOperation.Configuration.Actions? = nil, conditions: Okta.Conditions? = nil, id: String? = nil, name: String? = nil) {
            self.actions = actions
            self.conditions = conditions
            self.id = id
            self.name = name
        }
    }
}

extension Okta.RealmAssignmentOperationResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case scheduled
        case inProgress
        case failed
        case other(String)
    }
}

extension Okta.RealmAssignmentOperationResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssignmentOperation: Hashable, Sendable, JSON.Coded {
        public var configuration: Okta.RealmAssignmentOperationResponse.AssignmentOperation.Configuration?

        public init(configuration: Okta.RealmAssignmentOperationResponse.AssignmentOperation.Configuration? = nil) {
            self.configuration = configuration
        }
    }
}
