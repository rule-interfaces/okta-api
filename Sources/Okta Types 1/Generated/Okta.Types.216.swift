import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FCMConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("fileName")
        public var fileName: String?
        @Named("projectId")
        public var projectId: String?
        @Named("serviceAccountJson")
        public var serviceAccountJson: JSON?

        public init(fileName: String? = nil, projectId: String? = nil, serviceAccountJson: JSON? = nil) {
            self.fileName = fileName
            self.projectId = projectId
            self.serviceAccountJson = serviceAccountJson
        }
    }
}
