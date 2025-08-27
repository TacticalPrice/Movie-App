//
//  MovieDetailVC.swift
//  Movie App
//
//  Created by Ujjwal Rajput on 30/08/25.
//

import UIKit
import Kingfisher

class MovieDetailVC: UIViewController {
    private let movie: Movie
    private var recommendedMovies: [Movie] = []

    private let scrollView = UIScrollView()
    private let contentView = UIView()

    private let posterImageView: UIImageView = {
        let iv = UIImageView()
        iv.contentMode = .scaleAspectFill
        iv.clipsToBounds = true
        return iv
    }()

    private let titleLabel: UILabel = {
        let lbl = UILabel()
        lbl.font = .boldSystemFont(ofSize: 24)
        lbl.numberOfLines = 0
        return lbl
    }()

    private let overviewLabel: UILabel = {
        let lbl = UILabel()
        lbl.font = .systemFont(ofSize: 16)
        lbl.numberOfLines = 0
        return lbl
    }()

    private let sectionTitleLabel: UILabel = {
        let lbl = UILabel()
        lbl.text = "Recommended For You"
        lbl.font = .boldSystemFont(ofSize: 20)
        return lbl
    }()

    private let collectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.itemSize = CGSize(width: 120, height: 180)
        layout.minimumLineSpacing = 10
        let cv = UICollectionView(frame: .zero, collectionViewLayout: layout)
        cv.showsHorizontalScrollIndicator = false
        return cv
    }()

    init(movie: Movie) {
        self.movie = movie
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        title = movie.title
        view.backgroundColor = .systemBackground

        setupLayout()
        configureContent()
        fetchRecommendedMovies()
    }

    private func setupLayout() {
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)
        [posterImageView, titleLabel, overviewLabel, sectionTitleLabel, collectionView].forEach {
            contentView.addSubview($0)
        }

        collectionView.register(RecommendedMovieCell.self, forCellWithReuseIdentifier: RecommendedMovieCell.identifier)
        collectionView.dataSource = self

        scrollView.frame = view.bounds
        contentView.frame = scrollView.bounds

        posterImageView.frame = CGRect(x: 0, y: 0, width: view.frame.width, height: 250)
        titleLabel.frame = CGRect(x: 16, y: 260, width: view.frame.width - 32, height: 30)
        overviewLabel.frame = CGRect(x: 16, y: 300, width: view.frame.width - 32, height: 100)
        sectionTitleLabel.frame = CGRect(x: 16, y: 410, width: view.frame.width - 32, height: 30)
        collectionView.frame = CGRect(x: 0, y: 450, width: view.frame.width, height: 200)
    }

    private func configureContent() {
        if let url = movie.posterURL {
            posterImageView.kf.setImage(with: url)
        }
        titleLabel.text = movie.title
        overviewLabel.text = movie.overview
    }

    private func fetchRecommendedMovies() {
        NetworkManager.shared.request(
            endpoint: .recommendedMovies(movieID: movie.id),
            responseType: MovieResponse.self
        ) { [weak self] result in
            switch result {
            case .success(let response):
                DispatchQueue.main.async {
                    self?.recommendedMovies = response.results
                    self?.collectionView.reloadData()
                }
            case .failure(let error):
                print("Error: \(error)")
            }
        }
    }
}

extension MovieDetailVC: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return recommendedMovies.count
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(
            withReuseIdentifier: RecommendedMovieCell.identifier,
            for: indexPath
        ) as? RecommendedMovieCell else {
            return UICollectionViewCell()
        }
        cell.configure(with: recommendedMovies[indexPath.row])
        return cell
    }
}
