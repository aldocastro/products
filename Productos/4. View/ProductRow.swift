//
//  ProductRowView.swift
//  Productos
//
//  Created by Aldo Castro on 17.11.25.
//

import SwiftUI

struct ProductRow: View {
    let product: Product
    var isFavorite: Bool = false
    
    var body: some View {
        HStack(alignment: .center) {
            AsyncImage(url: URL(string: product.thumbnail)) { image in
                image
                    .resizable()
                    .frame(width: 70, height: 70)
                    .scaledToFill()
            } placeholder: {
                Image(systemName: "questionmark.circle.fill")
                    .resizable()
                    .frame(width: 70, height: 70)
                    .scaledToFit()
                    .foregroundColor(.gray)
            }
            VStack(alignment: .leading) {
                Text(product.title)
                    .font(.headline)

                Text(String(format: "Price: %.2f", product.price))
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
            Spacer()
            Image(systemName: "heart.fill")
                .frame(height: 50)
                .padding(15)
                .opacity(isFavorite ? 1.0 : 0.0)
        }
    }
}

#Preview {
    ProductRow(product: Product.sample)
}
