import SwiftUI
import PhotosUI

struct UserImagePicker: View {
    
    @State private var selectedItem: PhotosPickerItem? = nil
    @State private var selectedImage: Image? = nil
    
    var body: some View {
        VStack {
            // Display the selected image if available
            if let selectedImage {
                selectedImage
                    .resizable()
                    .scaledToFit()
                    .frame(width: 200, height: 200)
            } else {
                Text("No image selected")
            }
            
            // 3. The PhotosPicker view
            PhotosPicker(
                selection: $selectedItem,
                matching: .images, // Filter to only show images
                photoLibrary: .shared()
            ) {
                Text("Select Image")
            }
            .buttonStyle(.borderedProminent)
            
            // Watch for changes to the selected item and load the image
        }
        .onChange(of: selectedItem) { newItem in
            Task { // Use a Task for the asynchronous loading process
                if let data = try? await newItem?.loadTransferable(type: Data.self) {
                    if let uiImage = UIImage(data: data) {
                        // Update the main thread state with the UIImage
                        await MainActor.run {
                            self.selectedImage = Image(uiImage: uiImage)
                        }
                    }
                }
            }
        }
    }
}

#Preview {
    UserImagePicker()
}
