import SwiftUI
import PhotosUI

struct UserImagePicker: View {

    @Binding var imageData: Data?

    @State private var selectedItem: PhotosPickerItem?

    var body: some View {
        VStack(spacing: 12) {

            // Аватар
            Group {
                if let data = imageData,
                   let uiImage = UIImage(data: data) {
                    Image(uiImage: uiImage)
                        .resizable()
                        .scaledToFill()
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

            // Кнопка выбора
            PhotosPicker(
                selection: $selectedItem,
                matching: .images,
                photoLibrary: .shared()
            ) {
                Text("Change photo")
                    .font(.subheadline)
            }
        }
        .onChange(of: selectedItem) { newItem in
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
