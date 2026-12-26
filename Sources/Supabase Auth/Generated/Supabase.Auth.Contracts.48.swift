public import Coder
public import Email
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3986
public import Supabase_Auth_Types

extension Supabase.Auth.Path {
    public struct Verify: Sendable {
        package let contract: SupabaseAuthContracts.API
    }
}

extension Supabase.Auth.Path {
    public var verify: Supabase.Auth.Path.Verify { .init(contract: contract) }
}

extension Supabase.Auth.Path.Verify {
    public func get(token: String, type: SupabaseAuthContracts.API.Verify.Request.GetQuery.TypeValue, redirectTo: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) async throws(Supabase.Auth.Failure) {
        _ = try await self.contract.verify.get(SupabaseAuthContracts.API.Verify.Request.GetQuery(token: token, type: type, redirectTo: redirectTo))
    }

    public func create(
        type: SupabaseAuthContracts.API.Verify.Request.Create.TypeValue? = nil,
        token: String? = nil,
        tokenHash: String? = nil,
        email: Coder::Coder.Text<Email::Email.Address>? = nil,
        phone: String? = nil,
        redirectTo: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
    ) async throws(Supabase.Auth.Failure) -> Supabase.Auth.AccessTokenResponse {
        try await self.contract.verify.create(SupabaseAuthContracts.API.Verify.Request.Create(type: type, token: token, tokenHash: tokenHash, email: email, phone: phone, redirectTo: redirectTo))
    }

    public func getReply(
        token: String,
        type: SupabaseAuthContracts.API.Verify.Request.GetQuery.TypeValue,
        redirectTo: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
    ) async throws(Supabase.Auth.Failure) -> HTTP.Reply.Message<SupabaseAuthContracts.API.Verify.Reply.GetHeaders, HTTP.Reply.Nothing> {
        try await self.contract.verify.get(SupabaseAuthContracts.API.Verify.Request.GetQuery(token: token, type: type, redirectTo: redirectTo))
    }
}
