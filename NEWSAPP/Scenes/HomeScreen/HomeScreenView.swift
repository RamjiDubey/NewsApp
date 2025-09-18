//
//  HomeScreenView.swift
//  NewsApp
//
//  Created by RAM JI DUBEY on 15/09/25.
//

import SwiftUI

struct HomeScreenView: View {
    @ObservedObject private(set) var viewModel: HomeViewModel
    @FocusState private var isTextFieldFocused: Bool
    var body: some View {
        VStack {
            searchField
            articleList
        }
    }
    
    private var searchField: some View {
        HStack(alignment: .center, spacing: 0) {
            searchIcon
            searchBarView
        }
        .background(.white)
        .overlay {
            RoundedRectangle(cornerRadius: 8)
                .stroke(style: StrokeStyle(lineWidth: 1))
        }
        .padding(.horizontal)
    }
    
    private var searchIcon: some View {
        Image(.searchIcon)
            .renderingMode(.template)
            .foregroundColor(.black)
            .frame(width: 44, height: 44)
    }
    
    private var searchBarView: some View {
        TextField("Search...", text: $viewModel.searchText) { isEditing in
            viewModel.updateSearchBar(focused: isEditing)
        }
        .focused($isTextFieldFocused)
        .onSubmit {
            guard !viewModel.searchText.isEmpty else {
                isTextFieldFocused = true
                return
            }
            viewModel.onRefresh()
        }
        .submitLabel(.search)
        .autocorrectionDisabled()
        .foregroundColor(Color.black)
        .font(.body)
        .padding(.horizontal, 16)
    }
    
    private var articleList: some View {
        ScrollView(.vertical, showsIndicators: false) {
            if viewModel.isInitalFetch, viewModel.isFetching {
                PlaceholderView()
            } else {
                LazyVStack(spacing: 10) {
                    ForEach(viewModel.articles) { article in
                        create(article: article)
                            .id(article.id)
                            .frame(width: ScreenSize.screenWidth)
                            .onTapGesture {
                                viewModel.articleDetail(article)
                            }
                    }
                }
                .padding(.top, 5)
            }
        }
        .refreshable {
            viewModel.onRefresh()
        }
        .frame(width: ScreenSize.screenWidth)
    }
    
    private func create(article: Article) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            articleImage(article.urlToImage ?? "")
            Text(article.title ?? "")
                .font(.headline)
                .foregroundColor(.black)
                .lineLimit(2)
                .truncationMode(.tail)
                .multilineTextAlignment(.leading)
        }
        .background(.secondary.opacity(0.4))
        .frame(height: ScreenSize.screenHeight / 4)
        .cornerRadius(10)
        .padding()
    }
    
    private func articleImage(_ urlString: String) -> some View {
        GeometryReader { reader in
            ImageView(url: URL(string: urlString))
                .clipped()
                .aspectRatio(1, contentMode: .fill)
                .frame(width: reader.size.width, height: reader.size.height)
                .cornerRadius(10)
        }
    }
}

struct PlaceholderView: View {
    var body: some View {
        VStack {
            ScrollView(.vertical) {
                ForEach(0...4, id: \.self) { _ in
                    Image(.imageDownloadPlaceholder)
                        .resizable()
                        .renderingMode(.original)
                        .frame(width: ScreenSize.screenWidth, height: 200)
                        .padding(.vertical, 16)
                        .padding(.horizontal, 16)
                }
            }
        }
    }
}
