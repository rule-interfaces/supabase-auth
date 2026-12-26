public import Supabase_Auth_Types

extension Supabase.Auth.Path.Admin {
    public struct Sso: Sendable {
        package let contract: SupabaseAuthContracts.API
    }
}

extension Supabase.Auth.Path.Admin {
    public var sso: Supabase.Auth.Path.Admin.Sso { .init(contract: contract) }
}
