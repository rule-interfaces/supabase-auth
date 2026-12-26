public import Supabase_Auth_Types

extension Supabase.Auth.Path.Admin {
    public struct Oauth: Sendable {
        package let contract: SupabaseAuthContracts.API
    }
}

extension Supabase.Auth.Path.Admin {
    public var oauth: Supabase.Auth.Path.Admin.Oauth { .init(contract: contract) }
}
