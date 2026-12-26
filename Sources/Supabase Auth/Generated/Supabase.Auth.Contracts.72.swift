public import Supabase_Auth_Types

extension Supabase.Auth.Path {
    public struct Admin: Sendable {
        package let contract: SupabaseAuthContracts.API
    }
}

extension Supabase.Auth.Path {
    public var admin: Supabase.Auth.Path.Admin { .init(contract: contract) }
}
