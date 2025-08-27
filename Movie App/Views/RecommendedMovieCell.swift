//
//  RecommendedMovieCell.swift
//  Movie App
//
//  Created by Ujjwal Rajput on 30/08/25.
//

import UIKit
import Kingfisher

class RecommendedMovieCell: UICollectionViewCell {
    static let identifier = "RecommendedMovieCell"

    private let posterImageView: UIImageView = {
        let iv = UIImageView()
        iv.contentMode = .scaleAspectFill
        iv.layer.cornerRadius = 8
        iv.clipsToBounds = true
        return iv
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        contentView.addSubview(posterImageView)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        posterImageView.frame = contentView.bounds
    }

    func configure(with movie: Movie) {
        if let url = movie.posterURL {
            posterImageView.kf.setImage(with: url)
        }
    }
}
