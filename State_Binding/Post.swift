//
//  Post.swift
//  State_Binding
//
//  Created by Paulo Sonzzini Ribeiro de Souza on 06/09/25.
//

import Foundation
import SwiftUI

struct Post: Identifiable {
	let id = UUID()
	let title: String
	let imageName: String
	var numLikes: Int
	var isFavorite: Bool
	
	init(title: String, imageName: String, numLikes: Int = 0, isFavorite: Bool = false) {
		self.title = title
		self.imageName = imageName
		self.numLikes = numLikes
		self.isFavorite = isFavorite
	}
}
