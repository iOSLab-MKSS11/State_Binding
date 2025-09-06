//
//  ContentView.swift
//  State_Binding
//
//  Created by Paulo Sonzzini Ribeiro de Souza on 06/09/25.
//

import SwiftUI

struct ContentView: View {
	
	var posts: [Post] = [
		Post(title: "Meu irmão está noivo!", imageName: "casamento", numLikes: 3500),
		Post(title: "Aprendendo Swift!", imageName: "swift", isFavorite: true),
		Post(title: "Dicas para o seu sextou", imageName: "sextou")
	]
	
	@State var post = Post(title: "Meu irmão está noivo!", imageName: "casamento", numLikes: 3500)
	
	var body: some View {
		NavigationStack {
			
			ScrollView {
//				ForEach(posts) { post in
//					NavigationLink {
//						PostDetailView(post: post)
//					} label: {
//						PostCard(post: post)
//							.padding(.bottom, 50)
//							.foregroundStyle(.black)
//					}
//				}
				
				NavigationLink {
					PostDetailView(post: $post)
				} label: {
					PostCard(post: $post)
						.foregroundStyle(.black)
				}

			}
			
			.navigationTitle("Home")
		}

	}
}

#Preview {
	ContentView()
}
