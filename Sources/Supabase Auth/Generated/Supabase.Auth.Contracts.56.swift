public import Supabase_Auth_Types

extension Supabase.Auth.Path.User {
    public struct Identities: Sendable {
        package let contract: SupabaseAuthContracts.API
    }
}

extension Supabase.Auth.Path.User {
    public var identities: Supabase.Auth.Path.User.Identities { .init(contract: contract) }
}
