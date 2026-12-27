public import Okta

extension Okta.API {
    public enum Laws {}
}

extension Okta.API.Laws {
    public static func reads(_ call: Okta.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Okta.API.router)
    }
}
