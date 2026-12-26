public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3986
public import Supabase_Auth_Types

extension Supabase.Auth.Path {
    public struct Authorize: Sendable {
        package let contract: SupabaseAuthContracts.API
    }
}

extension Supabase.Auth.Path {
    public var authorize: Supabase.Auth.Path.Authorize { .init(contract: contract) }
}

extension Supabase.Auth.Path.Authorize {
    public func get(
        provider: String,
        scopes: String? = nil,
        inviteToken: String? = nil,
        redirectTo: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        codeChallenge: String? = nil,
        codeChallengeMethod: SupabaseAuthContracts.API.Authorize.Request.GetQuery.CodeChallengeMethod? = nil
    ) async throws(Supabase.Auth.Failure) {
        _ = try await self.contract.authorize.get(
            SupabaseAuthContracts.API.Authorize.Request.GetQuery(
                provider: provider,
                scopes: scopes,
                inviteToken: inviteToken,
                redirectTo: redirectTo,
                codeChallenge: codeChallenge,
                codeChallengeMethod: codeChallengeMethod
            )
        )
    }

    public func getReply(
        provider: String,
        scopes: String? = nil,
        inviteToken: String? = nil,
        redirectTo: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        codeChallenge: String? = nil,
        codeChallengeMethod: SupabaseAuthContracts.API.Authorize.Request.GetQuery.CodeChallengeMethod? = nil
    ) async throws(Supabase.Auth.Failure) -> HTTP.Reply.Message<SupabaseAuthContracts.API.Authorize.Reply.GetHeaders, HTTP.Reply.Nothing> {
        try await self.contract.authorize.get(
            SupabaseAuthContracts.API.Authorize.Request.GetQuery(
                provider: provider,
                scopes: scopes,
                inviteToken: inviteToken,
                redirectTo: redirectTo,
                codeChallenge: codeChallenge,
                codeChallengeMethod: codeChallengeMethod
            )
        )
    }
}
