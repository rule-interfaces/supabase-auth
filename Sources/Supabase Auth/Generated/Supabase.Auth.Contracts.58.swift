public import Supabase_Auth_Types

extension Supabase.Auth.Path.User {
    public struct Oauth: Sendable {
        package let contract: SupabaseAuthContracts.API
    }
}

extension Supabase.Auth.Path.User {
    public var oauth: Supabase.Auth.Path.User.Oauth { .init(contract: contract) }
}
