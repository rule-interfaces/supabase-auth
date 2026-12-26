public import Coder
public import IETF_RFC_3986
public import JSON
public import Supabase_Auth_Types

extension Supabase.Auth.Path.Admin {
    public struct CustomProvider: Sendable {
        package let contract: SupabaseAuthContracts.API
        package let identifier: String
    }
}

extension Supabase.Auth.Path.Admin {
    public func customProvider(_ identifier: String) -> Supabase.Auth.Path.Admin.CustomProvider { .init(contract: contract, identifier: identifier) }
}

extension Supabase.Auth.Path.Admin.CustomProvider {
    public func get() async throws(Supabase.Auth.Failure) -> Supabase.Auth.CustomOAuthProvider { try await self.contract.admin.customProviders.get(identifier: self.identifier) }

    public func update(
        name: String? = nil,
        clientId: String? = nil,
        clientSecret: String? = nil,
        clientAuthMethod: SupabaseAuthContracts.API.Admin.CustomProviders.Request.Update.ClientAuthMethod? = nil,
        clientAssertionAudience: String? = nil,
        acceptableClientIds: [String]? = nil,
        scopes: [String]? = nil,
        pkceEnabled: Bool? = nil,
        attributeMapping: JSON? = nil,
        customClaimsAllowlist: [String]? = nil,
        authorizationParams: [String: String]? = nil,
        enabled: Bool? = nil,
        emailOptional: Bool? = nil,
        issuer: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        discoveryUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        skipNonceCheck: Bool? = nil,
        authorizationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        tokenUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        userinfoUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        jwksUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
    ) async throws(Supabase.Auth.Failure) -> Supabase.Auth.CustomOAuthProvider {
        try await self.contract.admin.customProviders.update(
            identifier: self.identifier,
            SupabaseAuthContracts.API.Admin.CustomProviders.Request.Update(
                name: name,
                clientId: clientId,
                clientSecret: clientSecret,
                clientAuthMethod: clientAuthMethod,
                clientAssertionAudience: clientAssertionAudience,
                acceptableClientIds: acceptableClientIds,
                scopes: scopes,
                pkceEnabled: pkceEnabled,
                attributeMapping: attributeMapping,
                customClaimsAllowlist: customClaimsAllowlist,
                authorizationParams: authorizationParams,
                enabled: enabled,
                emailOptional: emailOptional,
                issuer: issuer,
                discoveryUrl: discoveryUrl,
                skipNonceCheck: skipNonceCheck,
                authorizationUrl: authorizationUrl,
                tokenUrl: tokenUrl,
                userinfoUrl: userinfoUrl,
                jwksUri: jwksUri
            )
        )
    }

    public func delete() async throws(Supabase.Auth.Failure) { try await self.contract.admin.customProviders.delete(identifier: self.identifier) }
}
