//
//  ArticleDetailView.swift
//  ShoppingCart
//

import SwiftUI

struct ArticleDetailView: View {
    @ObservedObject private(set) var viewModel: ArticleDetailViewModel
    var body: some View {
        ZStack {
            articleDetailView
            headerView
        }
    }
    
    private var headerView: some View {
        HStack(alignment: .center) {
            Button {
                viewModel.backButtonTapped()
                HapticGenerator.generate(.heavy)
            } label: {
                Image(.backIcon)
                    .resizable()
                    .frame(width: 35, height: 35)
            }
            Spacer()
            Button {
                HapticGenerator.generate(.heavy)
                viewModel.bookmarkButtonTapped()
            } label: {
                Image(viewModel.isBookmarked ? .iconBookmarkRed : .iconBookmarkWhite)
                    .resizable()
                    .renderingMode(viewModel.isBookmarked ? .original : .template)
                    .foregroundStyle(.black)
                    .frame(width: 25, height: 25)
            }
        }
        .padding()
        .frame(maxHeight: .infinity, alignment: .top)
    }
    
    private var articleDetailView: some View {
        ScrollView(.vertical, showsIndicators: false) {
            articleImage(viewModel.article.urlToImage ?? "")
                .frame(height: ScreenSize.screenHeight / 2)
            VStack(alignment: .leading, spacing: 24) {
                Text(viewModel.article.title ?? "")
                    .font(.system(size: 18, weight: .bold))
                    .foregroundStyle(.black)
                Text(viewModel.article.description ?? "")
                    .font(.system(size: 16, weight: .regular))
                    .multilineTextAlignment(.leading)
                    .foregroundStyle(.gray)
                HStack(alignment: .center, spacing: 16) {
                    Text("by- \(viewModel.article.author ?? "Unknown")")
                        .font(.system(size: 14, weight: .regular))
                        .multilineTextAlignment(.leading)
                        .foregroundStyle(.gray)
                    Spacer()
                    Text(viewModel.article.publishedAt?.toReadableDate() ?? "")
                        .font(.system(size: 12, weight: .regular))
                        .multilineTextAlignment(.leading)
                        .foregroundStyle(.black)
                }
            }
            .frame(maxWidth: .infinity)
            .padding()
        }
    }
    
    private func articleImage(_ urlString: String) -> some View {
        GeometryReader { reader in
            ImageView(url: URL(string: urlString))
                .clipped()
                .aspectRatio(1, contentMode: .fill)
                .frame(width: reader.size.width, height: reader.size.height)
                .cornerRadius(15)
        }
    }
}
