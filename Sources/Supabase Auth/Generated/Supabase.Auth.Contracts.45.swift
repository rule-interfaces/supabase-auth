public import Supabase_Auth_Types

extension Supabase.Auth {
    public struct Path: Sendable {
        package let contract: SupabaseAuthContracts.API

        public init(_ api: SupabaseAuthContracts.API) { contract = api }
    }
}
