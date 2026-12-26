public import Coder
public import Email
public import IETF_RFC_9562
public import JSON
public import Supabase_Auth_Types

extension Supabase.Auth.Path.Admin {
    public struct User: Sendable {
        package let contract: SupabaseAuthContracts.API
        package let userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Supabase.Auth.Path.Admin {
    public func user(_ userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Supabase.Auth.Path.Admin.User { .init(contract: contract, userId: userId) }
}

extension Supabase.Auth.Path.Admin.User {
    public func get() async throws(Supabase.Auth.Failure) -> Supabase.Auth.User { try await self.contract.admin.users.get(userId: self.userId) }

    public func update(
        id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        aud: String? = nil,
        role: String? = nil,
        email: Coder::Coder.Text<Email::Email.Address>? = nil,
        phone: String? = nil,
        password: String? = nil,
        passwordHash: String? = nil,
        emailConfirm: Bool? = nil,
        phoneConfirm: Bool? = nil,
        userMetadata: JSON? = nil,
        appMetadata: JSON? = nil,
        banDuration: String? = nil
    ) async throws(Supabase.Auth.Failure) -> Supabase.Auth.User {
        try await self.contract.admin.users.update(
            userId: self.userId,
            SupabaseAuthContracts.API.Admin.Users.Request.Update(
                id: id,
                aud: aud,
                role: role,
                email: email,
                phone: phone,
                password: password,
                passwordHash: passwordHash,
                emailConfirm: emailConfirm,
                phoneConfirm: phoneConfirm,
                userMetadata: userMetadata,
                appMetadata: appMetadata,
                banDuration: banDuration
            )
        )
    }

    public func delete(shouldSoftDelete: Bool? = nil) async throws(Supabase.Auth.Failure) -> JSON {
        try await self.contract.admin.users.delete(userId: self.userId, SupabaseAuthContracts.API.Admin.Users.Request.Delete(shouldSoftDelete: shouldSoftDelete))
    }
}
