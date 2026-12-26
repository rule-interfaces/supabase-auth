public import HTTP
public import HTTP_Router_Interface
public import Interface

extension SupabaseAuthContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Admin: Admin.Interface, Sendable {
        public protocol Interface {
            var generateLink: SupabaseAuthContracts.API.Admin.GenerateLink { get }
            var audit: SupabaseAuthContracts.API.Admin.Audit { get }
            var users: SupabaseAuthContracts.API.Admin.Users { get }
            var sso: SupabaseAuthContracts.API.Admin.Sso { get }
            var oauth: SupabaseAuthContracts.API.Admin.Oauth { get }
            var customProviders: SupabaseAuthContracts.API.Admin.CustomProviders { get }
        }
    }
}

extension SupabaseAuthContracts.API.Admin: HTTP.Interface {}
