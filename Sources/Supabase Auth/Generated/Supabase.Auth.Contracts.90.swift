public import Coder
public import IETF_RFC_3986
public import Supabase_Auth_Types

extension Supabase.Auth.Path.Oauth {
    public struct Token: Sendable {
        package let contract: SupabaseAuthContracts.API
    }
}

extension Supabase.Auth.Path.Oauth {
    public var token: Supabase.Auth.Path.Oauth.Token { .init(contract: contract) }
}

extension Supabase.Auth.Path.Oauth.Token {
    public func create(
        grantType: SupabaseAuthContracts.API.Oauth.Token.Request.Create.GrantType,
        code: String? = nil,
        redirectUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        codeVerifier: String? = nil,
        refreshToken: String? = nil,
        clientId: String? = nil,
        clientSecret: String? = nil
    ) async throws(Supabase.Auth.Failure) -> SupabaseAuthContracts.API.Oauth.Token.Reply.Create {
        try await self.contract.oauth.token.create(
            SupabaseAuthContracts.API.Oauth.Token.Request.Create(
                grantType: grantType,
                code: code,
                redirectUri: redirectUri,
                codeVerifier: codeVerifier,
                refreshToken: refreshToken,
                clientId: clientId,
                clientSecret: clientSecret
            )
        )
    }
}
