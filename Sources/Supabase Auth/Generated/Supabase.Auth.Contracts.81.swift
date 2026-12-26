public import Coder
public import IETF_RFC_3986
public import Supabase_Auth_Types

extension Supabase.Auth.Path.Admin.Oauth {
    public struct Client: Sendable {
        package let contract: SupabaseAuthContracts.API
        package let clientId: String
    }
}

extension Supabase.Auth.Path.Admin.Oauth {
    public func client(_ clientId: String) -> Supabase.Auth.Path.Admin.Oauth.Client { .init(contract: contract, clientId: clientId) }
}

extension Supabase.Auth.Path.Admin.Oauth.Client {
    public func get() async throws(Supabase.Auth.Failure) -> Supabase.Auth.OAuthClient { try await self.contract.admin.oauth.clients.get(clientId: self.clientId) }

    public func update(
        clientName: String? = nil,
        clientUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        logoUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        redirectUris: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]? = nil,
        grantTypes: [SupabaseAuthContracts.API.Admin.Oauth.Clients.Request.Update.GrantTypes]? = nil,
        tokenEndpointAuthMethod: SupabaseAuthContracts.API.Admin.Oauth.Clients.Request.Update.TokenEndpointAuthMethod? = nil
    ) async throws(Supabase.Auth.Failure) -> Supabase.Auth.OAuthClient {
        try await self.contract.admin.oauth.clients.update(
            clientId: self.clientId,
            SupabaseAuthContracts.API.Admin.Oauth.Clients.Request.Update(
                clientName: clientName,
                clientUri: clientUri,
                logoUri: logoUri,
                redirectUris: redirectUris,
                grantTypes: grantTypes,
                tokenEndpointAuthMethod: tokenEndpointAuthMethod
            )
        )
    }

    public func delete() async throws(Supabase.Auth.Failure) { try await self.contract.admin.oauth.clients.delete(clientId: self.clientId) }

    public func regenerateSecret() async throws(Supabase.Auth.Failure) -> Supabase.Auth.OAuthClient { try await self.contract.admin.oauth.clients.regenerateSecret(clientId: self.clientId) }
}
