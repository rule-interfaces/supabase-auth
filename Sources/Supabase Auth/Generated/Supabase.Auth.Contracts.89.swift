public import Coder
public import IETF_RFC_3986
public import Supabase_Auth_Types

extension Supabase.Auth.Path.Oauth.Clients {
    public struct Register: Sendable {
        package let contract: SupabaseAuthContracts.API
    }
}

extension Supabase.Auth.Path.Oauth.Clients {
    public var register: Supabase.Auth.Path.Oauth.Clients.Register { .init(contract: contract) }
}

extension Supabase.Auth.Path.Oauth.Clients.Register {
    public func create(
        clientName: String,
        redirectUris: [Coder::Coder.Text<IETF.RFC.`3986`.URI>],
        clientUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        logoUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        clientType: SupabaseAuthContracts.API.Oauth.Clients.Register.Request.Create.ClientType? = nil,
        tokenEndpointAuthMethod: SupabaseAuthContracts.API.Oauth.Clients.Register.Request.Create.TokenEndpointAuthMethod? = nil,
        grantTypes: [SupabaseAuthContracts.API.Oauth.Clients.Register.Request.Create.GrantTypes]? = nil,
        responseTypes: [String]? = nil,
        scope: String? = nil
    ) async throws(Supabase.Auth.Failure) -> Supabase.Auth.OAuthClient {
        try await self.contract.oauth.clients.register.create(
            SupabaseAuthContracts.API.Oauth.Clients.Register.Request.Create(
                clientName: clientName,
                redirectUris: redirectUris,
                clientUri: clientUri,
                logoUri: logoUri,
                clientType: clientType,
                tokenEndpointAuthMethod: tokenEndpointAuthMethod,
                grantTypes: grantTypes,
                responseTypes: responseTypes,
                scope: scope
            )
        )
    }
}
