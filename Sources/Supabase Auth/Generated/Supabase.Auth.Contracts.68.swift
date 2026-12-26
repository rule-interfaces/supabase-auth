public import Supabase_Auth_Types

extension Supabase.Auth.Path.Sso {
    public struct Saml: Sendable {
        package let contract: SupabaseAuthContracts.API
    }
}

extension Supabase.Auth.Path.Sso {
    public var saml: Supabase.Auth.Path.Sso.Saml { .init(contract: contract) }
}
