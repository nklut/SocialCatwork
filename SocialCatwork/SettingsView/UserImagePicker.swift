import SwiftUI
import PhotosUI

struct UserImagePicker: View {

    @Binding var imageData: Data?

    @State private var selectedItem: PhotosPickerItem?

    var body: some View {
        VStack(spacing: 12) {
            Group {
                // Show current pic
                if let data = imageData,
                   let uiImage = UIImage(data: data) {
                    Image(uiImage: uiImage)
                        .resizable()
                        .scaledToFill()
                // Or placeholder if none
                } else {
                    Image(systemName: "person.crop.circle.fill")
                        .resizable()
                        .scaledToFit()
                        .foregroundColor(.gray)
                        .padding(20)
                }
            }
            .frame(width: 100, height: 100)
            .clipShape(Circle())
            .background(Color(.systemGray6))
            .clipShape(Circle())
            
            // Picker from picture gallery
            PhotosPicker(
                selection: $selectedItem,
                matching: .images,
                photoLibrary: .shared()
            ) {
                Text("Change photo")
                    .font(.subheadline)
            }
        }
        // Called when image was picked
        .onChange(of: selectedItem) { _, newItem in
            guard let newItem else { return }

            Task {
                if let data = try? await newItem.loadTransferable(type: Data.self) {
                    await MainActor.run {
                        imageData = data
                    }
                }
            }
        }
    }
}
