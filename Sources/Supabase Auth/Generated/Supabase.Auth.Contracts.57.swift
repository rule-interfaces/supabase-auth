public import Coder
public import IETF_RFC_3986
public import Supabase_Auth_Types

extension Supabase.Auth.Path.User.Identities {
    public struct Authorize: Sendable {
        package let contract: SupabaseAuthContracts.API
    }
}

extension Supabase.Auth.Path.User.Identities {
    public var authorize: Supabase.Auth.Path.User.Identities.Authorize { .init(contract: contract) }
}

extension Supabase.Auth.Path.User.Identities.Authorize {
    public func get(
        provider: String,
        scopes: String? = nil,
        redirectTo: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        skipHttpRedirect: Bool? = nil,
        codeChallenge: String? = nil,
        codeChallengeMethod: SupabaseAuthContracts.API.User.Identities.Authorize.Request.GetQuery.CodeChallengeMethod? = nil
    ) async throws(Supabase.Auth.Failure) -> SupabaseAuthContracts.API.User.Identities.Authorize.Reply.Get {
        try await self.contract.user.identities.authorize.get(
            SupabaseAuthContracts.API.User.Identities.Authorize.Request.GetQuery(
                provider: provider,
                scopes: scopes,
                redirectTo: redirectTo,
                skipHttpRedirect: skipHttpRedirect,
                codeChallenge: codeChallenge,
                codeChallengeMethod: codeChallengeMethod
            )
        )
    }
}
