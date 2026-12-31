public import Coder
public import Email
public import IETF_RFC_9562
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
        grantType: SupabaseAuthContracts.API.Token.Request.CreateQuery.GrantType,
        refreshToken: String? = nil,
        password: String? = nil,
        email: Coder::Coder.Text<Email::Email.Address>? = nil,
        phone: String? = nil,
        idToken: String? = nil,
        accessToken: String? = nil,
        nonce: String? = nil,
        provider: SupabaseAuthContracts.API.Token.Request.Create.Provider? = nil,
        clientId: String? = nil,
        issuer: String? = nil,
        linkIdentity: Bool? = nil,
        gotrueMetaSecurity: Supabase.Auth.GoTrueSecurity? = nil,
        authCode: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        codeVerifier: String? = nil,
        message: String? = nil,
        signature: String? = nil,
        chain: SupabaseAuthContracts.API.Token.Request.Create.Chain? = nil
    ) async throws(Supabase.Auth.Failure) -> Supabase.Auth.AccessTokenResponse {
        try await self.contract.token.create(
            SupabaseAuthContracts.API.Token.Request.CreateQuery(grantType: grantType),
            SupabaseAuthContracts.API.Token.Request.Create(
                refreshToken: refreshToken,
                password: password,
                email: email,
                phone: phone,
                idToken: idToken,
                accessToken: accessToken,
                nonce: nonce,
                provider: provider,
                clientId: clientId,
                issuer: issuer,
                linkIdentity: linkIdentity,
                gotrueMetaSecurity: gotrueMetaSecurity,
                authCode: authCode,
                codeVerifier: codeVerifier,
                message: message,
                signature: signature,
                chain: chain
            )
        )
    }
}
