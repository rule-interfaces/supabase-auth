public import Coder
public import HTTP
public import HTTP_Router_Reply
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
        codeChallenge: String? = nil,
        codeChallengeMethod: SupabaseAuthContracts.API.User.Identities.Authorize.Request.GetQuery.CodeChallengeMethod? = nil
    ) async throws(Supabase.Auth.Failure) {
        _ = try await self.contract.user.identities.authorize.get(
            SupabaseAuthContracts.API.User.Identities.Authorize.Request.GetQuery(
                provider: provider,
                scopes: scopes,
                redirectTo: redirectTo,
                codeChallenge: codeChallenge,
                codeChallengeMethod: codeChallengeMethod
            )
        )
    }

    public func getReply(
        provider: String,
        scopes: String? = nil,
        redirectTo: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        codeChallenge: String? = nil,
        codeChallengeMethod: SupabaseAuthContracts.API.User.Identities.Authorize.Request.GetQuery.CodeChallengeMethod? = nil
    ) async throws(Supabase.Auth.Failure) -> HTTP.Reply.Message<SupabaseAuthContracts.API.User.Identities.Authorize.Reply.GetHeaders, HTTP.Reply.Nothing> {
        try await self.contract.user.identities.authorize.get(
            SupabaseAuthContracts.API.User.Identities.Authorize.Request.GetQuery(
                provider: provider,
                scopes: scopes,
                redirectTo: redirectTo,
                codeChallenge: codeChallenge,
                codeChallengeMethod: codeChallengeMethod
            )
        )
    }
}
