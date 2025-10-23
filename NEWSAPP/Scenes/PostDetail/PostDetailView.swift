//
//  ArticleDetailView.swift
//  NewsApp
//
//

import SwiftUI

struct PostDetailView: View {
    @ObservedObject private(set) var viewModel: PostDetailViewModel
    var body: some View {
        VStack {
            headerView
            postDetailView
            Spacer()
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
                viewModel.favoriteButtonTapped()
            } label: {
                Image(viewModel.isFavorite ? .likedButton : .likeButton)
                    .resizable()
                    .foregroundStyle(.black)
                    .frame(width: 25, height: 25)
            }
        }
        .padding()
    }
    
    private var postDetailView: some View {
        VStack(alignment: .leading, spacing: 24) {
            Text(viewModel.post.title)
                .font(.system(size: 18, weight: .bold))
                .foregroundStyle(.black)
            Text(viewModel.post.body)
                .font(.system(size: 16, weight: .regular))
                .multilineTextAlignment(.leading)
                .foregroundStyle(.gray)
        }
        .frame(maxWidth: .infinity)
        .padding()
    }
}
