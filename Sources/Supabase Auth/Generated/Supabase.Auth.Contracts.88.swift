public import Supabase_Auth_Types

extension Supabase.Auth.Path.Oauth {
    public struct Clients: Sendable {
        package let contract: SupabaseAuthContracts.API
    }
}

extension Supabase.Auth.Path.Oauth {
    public var clients: Supabase.Auth.Path.Oauth.Clients { .init(contract: contract) }
}
