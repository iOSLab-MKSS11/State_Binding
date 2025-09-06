//
//  PostCard.swift
//  State_Binding
//
//  Created by Paulo Sonzzini Ribeiro de Souza on 06/09/25.
//

import SwiftUI

struct PostCard: View {
	
	@Binding var post: Post
	
	var body: some View {
		VStack(alignment: .leading) {
			Text(post.title)
				.padding(.leading)
			
			Image(post.imageName)
				.resizable()
//				.aspectRatio(contentMode: .fit)
				.scaledToFill()
				.frame(width: UIScreen.main.bounds.width, height: 350)
				.background(.black)
				.clipShape(Rectangle())
				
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
		}
		.font(.title2)
	}
}

#Preview {
	PostCard(post: .constant(Post(title: "Aprendendo Swift!", imageName: "swift", isFavorite: false)))
}
