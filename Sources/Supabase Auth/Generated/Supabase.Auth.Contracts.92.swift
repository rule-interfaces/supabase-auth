public import Supabase_Auth_Types

extension Supabase.Auth.Path.Oauth {
    public struct Authorizations: Sendable {
        package let contract: SupabaseAuthContracts.API
    }
}

extension Supabase.Auth.Path.Oauth {
    public var authorizations: Supabase.Auth.Path.Oauth.Authorizations { .init(contract: contract) }
}
