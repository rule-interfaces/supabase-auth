public import Coder
public import IETF_RFC_3986
public import IETF_RFC_9562
public import Supabase_Auth_Types

extension Supabase.Auth.Path.Admin.Sso {
    public struct Provider: Sendable {
        package let contract: SupabaseAuthContracts.API
        package let ssoProviderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Supabase.Auth.Path.Admin.Sso {
    public func provider(_ ssoProviderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Supabase.Auth.Path.Admin.Sso.Provider { .init(contract: contract, ssoProviderId: ssoProviderId) }
}

extension Supabase.Auth.Path.Admin.Sso.Provider {
    public func get() async throws(Supabase.Auth.Failure) -> Supabase.Auth.SSOProvider { try await self.contract.admin.sso.providers.get(ssoProviderId: self.ssoProviderId) }

    public func update(
        metadataUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        metadataXml: String? = nil,
        domains: [String]? = nil,
        attributeMapping: Supabase.Auth.SAMLAttributeMapping? = nil
    ) async throws(Supabase.Auth.Failure) -> Supabase.Auth.SSOProvider {
        try await self.contract.admin.sso.providers.update(
            ssoProviderId: self.ssoProviderId,
            SupabaseAuthContracts.API.Admin.Sso.Providers.Request.Update(metadataUrl: metadataUrl, metadataXml: metadataXml, domains: domains, attributeMapping: attributeMapping)
        )
    }

    public func delete() async throws(Supabase.Auth.Failure) -> Supabase.Auth.SSOProvider { try await self.contract.admin.sso.providers.delete(ssoProviderId: self.ssoProviderId) }
}
