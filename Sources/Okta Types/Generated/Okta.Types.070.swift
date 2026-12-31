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
    public struct UISchemasResponseObject: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        @Named("lastUpdated")
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("uiSchema")
        public var uiSchema: Okta.UISchemaObject
        @Named("_links")
        public var links: Okta.LinksSelf

        public init(created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, id: String, lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, uiSchema: Okta.UISchemaObject, links: Okta.LinksSelf) {
            self.created = created
            self.id = id
            self.lastUpdated = lastUpdated
            self.uiSchema = uiSchema
            self.links = links
        }
    }
}
