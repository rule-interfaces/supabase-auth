public import Supabase_Auth_Types

extension Supabase.Auth.Path {
    public struct Token: Sendable {
        package let contract: SupabaseAuthContracts.API
    }
}

extension Supabase.Auth.Path {
    public var token: Supabase.Auth.Path.Token { .init(contract: contract) }
}

extension Supabase.Auth.Path.Token {
    public func create(
        _ query: SupabaseAuthContracts.API.Token.Request.CreateQuery,
        _ request: SupabaseAuthContracts.API.Token.Request.Create
    ) async throws(Supabase.Auth.Failure) -> Supabase.Auth.AccessTokenResponse {
        try await self.contract.token.create(query, request)
    }
}
