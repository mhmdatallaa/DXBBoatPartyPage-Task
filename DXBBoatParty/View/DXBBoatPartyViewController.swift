//
//  ViewController.swift
//  DXBBoatParty
//
//  Created by Mohamed Atallah on 09/11/2025.
//

import UIKit

protocol BaseView: AnyObject {
    func updateUI(with: Event)
    func updateImage(with data: Data)
    func startLoading()
    func stopLoading()
}

final class DXBBoatPartyViewController: UIViewController {
    
    // MARK: - Properties
    private let presenter: BasePresenter
    
    // MARK: - Inits
    init(presenter: BasePresenter) {
        self.presenter = presenter
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - UI Elements
    private let scrollView = UIScrollView()
    private let contentView = UIView()
    private let coverImageView = UIImageView()
    private let titleLabel = UILabel()
    private let dateLabel = UILabel()
    private let artistLabel = UILabel()
    private let locationLabel = UILabel()
    private let descriptionBox = UITextView()
    private let buyButton = UIButton(type: .system)
    private let activityIndicator = UIActivityIndicatorView(style: .large)
    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
    
        setupUI()
        setupLayout()
        
        Task {
            await presenter.loadEvent()
        }
    }
    
    // MARK: - UI Setup
    private func setupUI() {
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        contentView.translatesAutoresizingMaskIntoConstraints = false
        coverImageView.translatesAutoresizingMaskIntoConstraints = false
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        dateLabel.translatesAutoresizingMaskIntoConstraints = false
        artistLabel.translatesAutoresizingMaskIntoConstraints = false
        locationLabel.translatesAutoresizingMaskIntoConstraints = false
        descriptionBox.translatesAutoresizingMaskIntoConstraints = false
        buyButton.translatesAutoresizingMaskIntoConstraints = false
        activityIndicator.translatesAutoresizingMaskIntoConstraints = false
        
        // ScrollView
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)
        
        // Cover Image
        coverImageView.contentMode = .scaleAspectFill
        coverImageView.clipsToBounds = true
        coverImageView.layer.cornerRadius = 16
        contentView.addSubview(coverImageView)
        
        // Title
        titleLabel.font = UIFont.boldSystemFont(ofSize: 28)
        titleLabel.textColor = .label
        contentView.addSubview(titleLabel)
        
        // Date
        dateLabel.font = UIFont.systemFont(ofSize: 16)
        dateLabel.textColor = .secondaryLabel
        contentView.addSubview(dateLabel)
        
        // Artist
        artistLabel.font = UIFont.systemFont(ofSize: 18, weight: .medium)
        artistLabel.textColor = .label
        contentView.addSubview(artistLabel)
        
        // Location
        locationLabel.font = UIFont.systemFont(ofSize: 16)
        locationLabel.textColor = .systemBlue
        contentView.addSubview(locationLabel)
        
        // Description
        descriptionBox.isEditable = false
        descriptionBox.isScrollEnabled = false
        descriptionBox.font = UIFont.systemFont(ofSize: 16)
        descriptionBox.textColor = .label
        descriptionBox.backgroundColor = UIColor.secondarySystemBackground
        descriptionBox.layer.cornerRadius = 12
        descriptionBox.textContainerInset = UIEdgeInsets(top: 12, left: 12, bottom: 12, right: 12)
        contentView.addSubview(descriptionBox)
        
        // Button
        buyButton.setTitle("Buy Tickets", for: .normal)
        buyButton.titleLabel?.font = UIFont.boldSystemFont(ofSize: 18)
        buyButton.backgroundColor = .systemBlue
        buyButton.tintColor = .white
        buyButton.layer.cornerRadius = 10
        buyButton.heightAnchor.constraint(equalToConstant: 50).isActive = true
        buyButton.addTarget(self, action: #selector(buyButtonTapped), for: .touchUpInside)
        contentView.addSubview(buyButton)
        
        // Activity Indicator
        view.addSubview(activityIndicator)
    }
    
    // MARK: - Layout Setup
    private func setupLayout() {
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor),
            
            coverImageView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 16),
            coverImageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            coverImageView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            coverImageView.heightAnchor.constraint(equalToConstant: 220),
            
            titleLabel.topAnchor.constraint(equalTo: coverImageView.bottomAnchor, constant: 16),
            titleLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            titleLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            
            dateLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 8),
            dateLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            dateLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            
            artistLabel.topAnchor.constraint(equalTo: dateLabel.bottomAnchor, constant: 8),
            artistLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            artistLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            
            locationLabel.topAnchor.constraint(equalTo: artistLabel.bottomAnchor, constant: 8),
            locationLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            locationLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            
            descriptionBox.topAnchor.constraint(equalTo: locationLabel.bottomAnchor, constant: 16),
            descriptionBox.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            descriptionBox.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            
            buyButton.topAnchor.constraint(equalTo: descriptionBox.bottomAnchor, constant: 24),
            buyButton.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            buyButton.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            buyButton.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -40),
            
            activityIndicator.centerXAnchor.constraint(equalTo: coverImageView.centerXAnchor),
            activityIndicator.centerYAnchor.constraint(equalTo: coverImageView.centerYAnchor)
        ])
    }
    
    // MARK: - Actions
    @objc private func buyButtonTapped() {
        let alert = UIAlertController(title: "Coming Soon", message: "Ticket purchase feature is not implemented yet.", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}


// MARK: - BaseView Protocol
extension DXBBoatPartyViewController: BaseView {
    func updateUI(with event: Event) {
        
        titleLabel.text = event.title
        dateLabel.text = event.date?.formatted(date: .abbreviated, time: .shortened)
        artistLabel.text = "Artist: \(event.artistName ?? "Unknown")"
        locationLabel.text = "📍 \(event.location ?? "Unknown location")"
        descriptionBox.text = event.description ?? "No description available"
    }
    
    func updateImage(with data: Data) {
        coverImageView.image = UIImage(data: data)
    }
    
    func startLoading() {
        activityIndicator.startAnimating()
    }
    
    func stopLoading() {
        activityIndicator.stopAnimating()
    }
}
