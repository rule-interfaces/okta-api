import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FulfillmentDataOrderDetails: Hashable, Sendable, JSON.Coded {
        @Named("customizationId")
        public var customizationId: String?
        @Named("inventoryProductId")
        public var inventoryProductId: String?
        @Named("productId")
        public var productId: String?

        public init(customizationId: String? = nil, inventoryProductId: String? = nil, productId: String? = nil) {
            self.customizationId = customizationId
            self.inventoryProductId = inventoryProductId
            self.productId = productId
        }
    }
}
