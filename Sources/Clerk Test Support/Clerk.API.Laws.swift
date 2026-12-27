public import Clerk

extension Clerk.API {
    public enum Laws {}
}

extension Clerk.API.Laws {
    public static func reads(_ call: Clerk.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Clerk.API.router)
    }
}
