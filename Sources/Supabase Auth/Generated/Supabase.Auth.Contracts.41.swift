public import HTTP
public import HTTP_Router_Interface
public import Interface

extension SupabaseAuthContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Oauth: Oauth.Interface, Sendable {
        public protocol Interface {
            var clients: SupabaseAuthContracts.API.Oauth.Clients { get }
            var token: SupabaseAuthContracts.API.Oauth.Token { get }
            var authorize: SupabaseAuthContracts.API.Oauth.Authorize { get }
            var authorizations: SupabaseAuthContracts.API.Oauth.Authorizations { get }
        }
    }
}

extension SupabaseAuthContracts.API.Oauth: HTTP.Interface {}
