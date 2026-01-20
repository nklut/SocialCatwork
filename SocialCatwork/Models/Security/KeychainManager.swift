import Security
import Foundation

final class KeychainManager {
    
    static let shared = KeychainManager()
    private init() {}
    
    @discardableResult
    // Save to KeyChain
    func save(_ data: String, for key: String) -> Bool {
        
        // String -> Data, for KeyChain
        guard let encodedData = data.data(using: .utf8) else { return false }
        
        // Clear previous value if exist
        delete(key)
        
        // Save query
        let query: [String: Any] = [
            // Ordinary password
            kSecClass as String: kSecClassGenericPassword,
            // Key name
            kSecAttrAccount as String: key,
            // Data
            kSecValueData as String: encodedData,
            // When available
            kSecAttrAccessible as String: kSecAttrAccessibleAfterFirstUnlock
        ]
        
        // Saving. Return errSecSuccess if success
        return SecItemAdd(query as CFDictionary, nil) == errSecSuccess
    }
    
    // Load data from KeyChain
    func load(_ key: String) -> String? {
        let query: [String: Any] = [
            // Ordinary password
            kSecClass as String: kSecClassGenericPassword,
            // Key name
            kSecAttrAccount as String: key,
            // Defines if data should be returned
            kSecReturnData as String: true,
            // Limit to only one match
            kSecMatchLimit as String: kSecMatchLimitOne
        ]
        
        // If data not found -> error
        var item: AnyObject?
        let status = SecItemCopyMatching(query as CFDictionary, &item)
        
        // Check status and decode
        guard status == errSecSuccess,
              let data = item as? Data,
              let value = String(data: data, encoding: .utf8) else {
            return nil
        }
        
        return value
    }
    
    // Delete data by key
    @discardableResult
    func delete(_ key: String) -> Bool {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrAccount as String: key
        ]
        
        return SecItemDelete(query as CFDictionary) == errSecSuccess
    }
    
    // Debug func Delete All "GenericPassword" data
    func clearAll() {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword
        ]
        SecItemDelete(query as CFDictionary)
    }
}
