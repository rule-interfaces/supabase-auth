public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3986
public import Supabase_Auth_Types

extension Supabase.Auth.Path.Oauth {
    public struct Authorize: Sendable {
        package let contract: SupabaseAuthContracts.API
    }
}

extension Supabase.Auth.Path.Oauth {
    public var authorize: Supabase.Auth.Path.Oauth.Authorize { .init(contract: contract) }
}

extension Supabase.Auth.Path.Oauth.Authorize {
    public func get(clientId: String, redirectUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>, codeChallenge: String, scope: String? = nil, state: String? = nil) async throws(Supabase.Auth.Failure) {
        _ = try await self.contract.oauth.authorize.get(
            SupabaseAuthContracts.API.Oauth.Authorize.Request.GetQuery(clientId: clientId, redirectUri: redirectUri, codeChallenge: codeChallenge, scope: scope, state: state)
        )
    }

    public func getReply(
        clientId: String,
        redirectUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
        codeChallenge: String,
        scope: String? = nil,
        state: String? = nil
    ) async throws(Supabase.Auth.Failure) -> HTTP.Reply.Message<SupabaseAuthContracts.API.Oauth.Authorize.Reply.GetHeaders, HTTP.Reply.Nothing> {
        try await self.contract.oauth.authorize.get(
            SupabaseAuthContracts.API.Oauth.Authorize.Request.GetQuery(clientId: clientId, redirectUri: redirectUri, codeChallenge: codeChallenge, scope: scope, state: state)
        )
    }
}
