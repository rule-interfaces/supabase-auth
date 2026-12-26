public import Supabase_Auth_Types

extension Supabase.Auth.Path.Oauth {
    public struct Authorization: Sendable {
        package let contract: SupabaseAuthContracts.API
        package let authorizationId: String
    }
}

extension Supabase.Auth.Path.Oauth {
    public func authorization(_ authorizationId: String) -> Supabase.Auth.Path.Oauth.Authorization { .init(contract: contract, authorizationId: authorizationId) }
}

extension Supabase.Auth.Path.Oauth.Authorization {
    public func get() async throws(Supabase.Auth.Failure) -> SupabaseAuthContracts.API.Oauth.Authorizations.Reply.Get {
        try await self.contract.oauth.authorizations.get(authorizationId: self.authorizationId)
    }

    public func consent(
        action: SupabaseAuthContracts.API.Oauth.Authorizations.Request.Consent.Action
    ) async throws(Supabase.Auth.Failure) -> SupabaseAuthContracts.API.Oauth.Authorizations.Reply.Consent {
        try await self.contract.oauth.authorizations.consent(authorizationId: self.authorizationId, SupabaseAuthContracts.API.Oauth.Authorizations.Request.Consent(action: action))
    }
}
