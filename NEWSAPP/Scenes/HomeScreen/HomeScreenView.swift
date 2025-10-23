//
//  HomeScreenView.swift
//  NewsApp
//
//  Created by RAM JI DUBEY on 23/10/25.
//

import SwiftUI

struct HomeScreenView: View {
    @ObservedObject private(set) var viewModel: HomeViewModel
    @FocusState private var isTextFieldFocused: Bool
    var body: some View {
        VStack {
            searchField
            postsList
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
    
    private var postsList: some View {
        ScrollView(.vertical, showsIndicators: false) {
            if viewModel.isInitalFetch, viewModel.isFetching {
                PlaceholderView()
            } else {
                LazyVStack(spacing: 10) {
                    ForEach(viewModel.posts) { post in
                        create(post: post)
                            .id(post.id)
                            .frame(width: ScreenSize.screenWidth)
                            .onTapGesture {
                                viewModel.postDetail(post)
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
    
    private func create(post: Post) -> some View {
        HStack(alignment: .center, spacing: 8) {
            Text("\(post.userId)")
                .font(.headline)
                .foregroundColor(.black)
            Text(post.title)
                .font(.headline)
                .foregroundColor(.black)
                .lineLimit(3)
                .truncationMode(.tail)
                .multilineTextAlignment(.leading)
            Spacer()
            Image(post.isFavorite ? .likedButton : .likeButton)
                .resizable()
                .frame(width: 16, height: 16)
                .onTapGesture {
                    viewModel.toggleFavorite(for: post)
                }
        }
        .padding(8)
        .background(.secondary.opacity(0.4))
        .cornerRadius(10)
        .padding()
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
