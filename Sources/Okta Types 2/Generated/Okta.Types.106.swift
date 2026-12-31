import Coder_Macros
public import JSON
public import JSON_Macros
public import Okta_Types_1

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UISchemaObject: Hashable, Sendable, JSON.Coded {
        @Named("buttonLabel")
        public var buttonLabel: String?
        public var elements: [Okta.UIElement]?
        public var label: String?
        public var type: String?

        public init(buttonLabel: String? = nil, elements: [Okta.UIElement]? = nil, label: String? = nil, type: String? = nil) {
            self.buttonLabel = buttonLabel
            self.elements = elements
            self.label = label
            self.type = type
        }
    }
}
