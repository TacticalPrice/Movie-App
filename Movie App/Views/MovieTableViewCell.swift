//
//  MovieTableViewCell.swift
//  Movie App
//
//  Created by Ujjwal Rajput on 30/08/25.
//

import UIKit
import Kingfisher

class MovieTableViewCell: UITableViewCell {
    static let identifier = "MovieTableViewCell"

    private let posterImageView: UIImageView = {
        let iv = UIImageView()
        iv.contentMode = .scaleAspectFill
        iv.clipsToBounds = true
        iv.layer.cornerRadius = 8
        return iv
    }()

    private let titleLabel: UILabel = {
        let lbl = UILabel()
        lbl.font = .boldSystemFont(ofSize: 18)
        lbl.numberOfLines = 2
        return lbl
    }()

    private let overviewLabel: UILabel = {
        let lbl = UILabel()
        lbl.font = .systemFont(ofSize: 14)
        lbl.textColor = .gray
        lbl.numberOfLines = 3
        return lbl
    }()

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        contentView.addSubview(posterImageView)
        contentView.addSubview(titleLabel)
        contentView.addSubview(overviewLabel)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        posterImageView.frame = CGRect(x: 10, y: 10, width: 80, height: 120)
        titleLabel.frame = CGRect(x: 100, y: 10, width: contentView.frame.size.width - 110, height: 40)
        overviewLabel.frame = CGRect(x: 100, y: 60, width: contentView.frame.size.width - 110, height: 70)
    }

    func configure(with movie: Movie) {
        titleLabel.text = movie.title
        overviewLabel.text = movie.overview
        if let url = movie.posterURL {
            posterImageView.kf.setImage(with: url)
        }
    }
}
