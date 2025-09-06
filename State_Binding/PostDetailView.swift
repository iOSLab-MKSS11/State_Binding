//
//  PostDetailView.swift
//  State_Binding
//
//  Created by Paulo Sonzzini Ribeiro de Souza on 06/09/25.
//

import SwiftUI

struct PostDetailView: View {
	
	@Binding var post: Post
	
	var body: some View {
		VStack {
			
			Image(post.imageName)
				.resizable()
				.scaledToFit()
				.frame(width: UIScreen.main.bounds.width, height: 500)
				.background(.gray.opacity(0.3))
			
			HStack {
				Image(systemName: "heart")
				Text("\(post.numLikes)")
				
				Spacer()
				
				Button {
					post.isFavorite.toggle()
				} label: {
					Image(systemName: post.isFavorite ? "bookmark.fill" : "bookmark")
						.foregroundStyle(post.isFavorite ? .yellow : .black)
				}
			}
			.padding(.horizontal)
			
			.navigationTitle(post.title)
		}
		.font(.title2)
	}
}

#Preview {
	PostDetailView(post: .constant(Post(title: "Meu irmão está noivo!", imageName: "casamento", numLikes: 3500)))
}
