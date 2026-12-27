public import Stytch

extension Stytch.API {
    public enum Laws {}
}

extension Stytch.API.Laws {
    public static func reads(_ call: Stytch.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Stytch.API.router)
    }
}
