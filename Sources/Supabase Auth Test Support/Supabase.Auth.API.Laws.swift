public import Supabase_Auth

extension Supabase.Auth.API {
    public enum Laws {}
}

extension Supabase.Auth.API.Laws {
    public static func reads(_ call: Supabase.Auth.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Supabase.Auth.API.router)
    }
}
