public import Supabase_Auth_Types

extension Supabase.Auth.Path {
    public struct Oauth: Sendable {
        package let contract: SupabaseAuthContracts.API
    }
}

extension Supabase.Auth.Path {
    public var oauth: Supabase.Auth.Path.Oauth { .init(contract: contract) }
}
