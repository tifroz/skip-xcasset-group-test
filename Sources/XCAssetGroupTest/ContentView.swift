import SwiftUI

struct ContentView: View {
    private let checks = [
        AssetCheck(
            title: "Root asset",
            imageName: "root_success",
            path: "Module.xcassets/root_success.imageset"
        ),
        AssetCheck(
            title: "One level down",
            imageName: "one_level_success",
            path: "Module.xcassets/myfolder/one_level_success.imageset"
        ),
        AssetCheck(
            title: "Two levels down",
            imageName: "two_level_success",
            path: "Module.xcassets/myfolder/deeper/two_level_success.imageset"
        ),
    ]

    var body: some View {
        VStack(spacing: 28) {
            Text("If you can see all three checkmarks below, the xcasset test is successful.")
                .font(.title2)
                .multilineTextAlignment(.center)

            VStack(spacing: 20) {
                ForEach(checks) { check in
                    AssetCheckRow(check: check)
                }
            }
        }
        .padding(32)
    }
}

struct AssetCheck: Identifiable {
    var id: String { imageName }
    let title: String
    let imageName: String
    let path: String
}

struct AssetCheckRow: View {
    let check: AssetCheck

    var body: some View {
        HStack(spacing: 16) {
            Image(check.imageName, bundle: .module)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 72, height: 72)
                .accessibilityLabel("\(check.title) checkmark")

            VStack(alignment: .leading, spacing: 4) {
                Text(check.title)
                    .font(.headline)

                Text(check.path)
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .lineLimit(2)
            }

            Spacer(minLength: 0)
        }
    }
}
