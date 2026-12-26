public import Supabase_Auth_Types

extension Supabase.Auth.Path {
    public struct Logout: Sendable {
        package let contract: SupabaseAuthContracts.API
    }
}

extension Supabase.Auth.Path {
    public var logout: Supabase.Auth.Path.Logout { .init(contract: contract) }
}

extension Supabase.Auth.Path.Logout {
    public func create(scope: SupabaseAuthContracts.API.Logout.Request.CreateQuery.Scope? = nil) async throws(Supabase.Auth.Failure) {
        try await self.contract.logout.create(SupabaseAuthContracts.API.Logout.Request.CreateQuery(scope: scope))
    }
}
