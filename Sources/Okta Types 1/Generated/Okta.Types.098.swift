import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssignedAppLink: Hashable, Sendable, JSON.Coded {
        @Named("appAssignmentId")
        public var appAssignmentId: String?
        @Named("appInstanceId")
        public var appInstanceId: String?
        @Named("appName")
        public var appName: String?
        @Named("credentialsSetup")
        public var credentialsSetup: Bool?
        public var hidden: Bool?
        public var id: String?
        public var label: String?
        @Named("linkUrl")
        public var linkUrl: String?
        @Named("logoUrl")
        public var logoUrl: String?
        @Named("sortOrder")
        public var sortOrder: Int64?

        public init(
            appAssignmentId: String? = nil,
            appInstanceId: String? = nil,
            appName: String? = nil,
            credentialsSetup: Bool? = nil,
            hidden: Bool? = nil,
            id: String? = nil,
            label: String? = nil,
            linkUrl: String? = nil,
            logoUrl: String? = nil,
            sortOrder: Int64? = nil
        ) {
            self.appAssignmentId = appAssignmentId
            self.appInstanceId = appInstanceId
            self.appName = appName
            self.credentialsSetup = credentialsSetup
            self.hidden = hidden
            self.id = id
            self.label = label
            self.linkUrl = linkUrl
            self.logoUrl = logoUrl
            self.sortOrder = sortOrder
        }
    }
}
