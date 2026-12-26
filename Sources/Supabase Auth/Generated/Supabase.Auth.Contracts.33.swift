public import HTTP
public import HTTP_Router_Interface
public import Interface

extension SupabaseAuthContracts.API.Admin {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Oauth: Oauth.Interface, Sendable {
        public protocol Interface {
            var clients: SupabaseAuthContracts.API.Admin.Oauth.Clients { get }
        }
    }
}

extension SupabaseAuthContracts.API.Admin.Oauth: HTTP.Interface {}
