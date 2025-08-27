//
//  HomeVC.swift
//  Movie App
//
//  Created by Ujjwal Rajput on 29/08/25.
//

import UIKit

class HomeVC: UIViewController {
    private var movies: [Movie] = []
    private let tableView = UITableView()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Popular Movies"
        view.backgroundColor = .systemBackground

        tableView.register(MovieTableViewCell.self, forCellReuseIdentifier: MovieTableViewCell.identifier)
        tableView.dataSource = self
        tableView.delegate = self

        view.addSubview(tableView)
        tableView.frame = view.bounds

        fetchMovies()
    }

    private func fetchMovies() {
        NetworkManager.shared.request(
            endpoint: .popularMovies,
            responseType: MovieResponse.self
        ) { [weak self] result in
            switch result {
            case .success(let response):
                DispatchQueue.main.async {
                    self?.movies = response.results
                    self?.tableView.reloadData()
                }
            case .failure(let error):
                print("Error: \(error)")
            }
        }
    }
}

extension HomeVC: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return movies.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(
            withIdentifier: MovieTableViewCell.identifier,
            for: indexPath
        ) as? MovieTableViewCell else {
            return UITableViewCell()
        }
        cell.configure(with: movies[indexPath.row])
        return cell
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        let movie = movies[indexPath.row]
        let vc = MovieDetailVC(movie: movie)
        navigationController?.pushViewController(vc, animated: true)
    }
}

