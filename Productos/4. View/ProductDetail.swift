//
//  ContentDetailView.swift
//  Productos
//
//  Created by Aldo Castro on 12.11.25.
//

import SwiftUI

struct ProductDetail: View {
    @Bindable var vm: CatalogViewModel
    @State var product: Product
    
    var body: some View {
        VStack {
            AsyncImage(url: URL(string: product.images[0])) { image in
                image
                    .resizable()
                    .scaledToFit()
                    .background(.gray.opacity(0.2))
            } placeholder: {
                Image(systemName: "photo")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 300)
                    .foregroundColor(.gray.opacity(0.4))
                    .padding([.top, .bottom], 80)
            }
            VStack(alignment:.leading) {
                HStack {
                    let (imageName, lblText) = vm.isFavorite(id: product.id) ?
                    ("heart.fill", "Quita de favoritos") : ("heart", "Añade a favoritos")
                    Text(product.title)
                        .font(.title)
                    Button {
                        vm.toggleFavorite(id: product.id)
                    } label: {
                        Label(lblText, systemImage: imageName)
                            .labelStyle(.iconOnly)
                            .foregroundStyle(.black)
                    }
                }
                HStack {
                    Text(product.category.rawValue.capitalized)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                    Spacer()
                    Text(product.price.formatted(.currency(code: "EUR")))
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
            }
            .padding(10)
            Divider()
            Text(product.description)
            Spacer()
        }
    }
}

#Preview {
    ProductDetail(vm: CatalogViewModel(repository: CatalogRepositoryTest()), product: Product.sample)
}
