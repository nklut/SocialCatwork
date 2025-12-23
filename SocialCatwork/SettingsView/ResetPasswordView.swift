import SwiftUI

struct ResetPasswordView: View {
    @State private var password = ""
    @State private var showingResetPasswordView: Bool = false
    
    @Binding var isPresented: Bool
    
    var body: some View {
        VStack {
            Text("Current Password")
            SecureField("", text: $password)
                .textFieldStyle(.roundedBorder)
                .font(AppStyle.shared.textFont)
            //.background(RoundedRectangle(cornerRadius: 8).stroke(Color.red))
                .padding(.horizontal)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                .submitLabel(.done)
            
            Text("New Password")
            SecureField("", text: $password)
                .textFieldStyle(.roundedBorder)
                .font(AppStyle.shared.textFont)
            //.background(RoundedRectangle(cornerRadius: 8).stroke(Color.red))
                .padding(.horizontal)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                .submitLabel(.done)
            
            Text("Repeat new Password")
            SecureField("", text: $password)
                .textFieldStyle(.roundedBorder)
                .font(AppStyle.shared.textFont)
            //.background(RoundedRectangle(cornerRadius: 8).stroke(Color.red))
                .padding(.horizontal)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                .submitLabel(.done)
            
            HStack {
                Button("Reset password") {
                   isPresented = false
                }
                
            }
            
        }
    }
}

