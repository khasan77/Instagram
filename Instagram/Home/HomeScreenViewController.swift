//
//  HomeScreenViewController.swift
//  Instagram
//
// Отвечает только за UI ленты: таблица, навигация, пикер фото.
// Вся оркестрация загрузки скрыта в HomeScreenViewModel.
//

import UIKit
import PhotosUI

final class HomeScreenViewController: UIViewController {

    private let mainView = HomeScreenView()
    private let viewModel = HomeScreenViewModel()

    // MARK: - UI Components 

    private let titleLabel: UILabel = {
        let label = UILabel()
        label.text = "Instagram"
        label.font = Fonts.billabong(size: 32)
        label.sizeToFit()
        return label
    }()

    // Анимация: пикер выезжает слева, возвращается справа
    private let pushLeftTransition: CATransition = {
        let transition = CATransition()
        transition.duration = 0.3
        transition.type = .push
        transition.subtype = .fromLeft
        transition.timingFunction = CAMediaTimingFunction(name: .easeInEaseOut)
        return transition
    }()

    private let pushRightTransition: CATransition = {
        let transition = CATransition()
        transition.duration = 0.3
        transition.type = .push
        transition.subtype = .fromRight
        transition.timingFunction = CAMediaTimingFunction(name: .easeInEaseOut)
        return transition
    }()

    private let createPostButton = ButtonFactory.makeIconButton(systemName: "plus", size: 25, weight: .regular)
    private let likesButton = ButtonFactory.makeIconButton(systemName: "heart", size: 23, weight: .regular)

    // MARK: - Lifecycle

    override func loadView() {
        view = mainView
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        setupNavBar()
        setupTableView()
        bindViewModel()

        mainView.setLoading(true)
        viewModel.loadFeed()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        // Тихо перезагружаем при возврате на вкладку (например, после подписки)
        viewModel.loadFeed()
    }

    // MARK: - Private

    private func setupNavBar() {
        navigationItem.titleView = titleLabel

        createPostButton.addTarget(self, action: #selector(createPostTapped), for: .touchUpInside)
        navigationItem.leftBarButtonItem = UIBarButtonItem(customView: createPostButton)

        likesButton.addTarget(self, action: #selector(likesButtonTapped), for: .touchUpInside)
        navigationItem.rightBarButtonItem = UIBarButtonItem(customView: likesButton)
    }

    private func setupTableView() {
        mainView.tableView.dataSource = self
        mainView.tableView.delegate = self
    }

    // Подписываемся на два события: обновление всей ленты и вставка нового поста
    private func bindViewModel() {
        viewModel.onPostsUpdated = { [weak self] in
            self?.mainView.setLoading(false)
            self?.mainView.tableView.reloadData()
        }
        viewModel.onNewPostAdded = { [weak self] in
            // Вставляем только первую строку — без полного reloadData, чтобы не терять скролл
            self?.mainView.tableView.insertRows(at: [IndexPath(row: 0, section: 0)], with: .automatic)
        }
    }

    @objc private func createPostTapped() {
        var config = PHPickerConfiguration()
        config.filter = .images
        config.selectionLimit = 1

        let picker = PHPickerViewController(configuration: config)
        picker.delegate = self

        navigationController?.view.layer.add(pushLeftTransition, forKey: nil)
        navigationController?.pushViewController(picker, animated: false)
    }

    @objc private func likesButtonTapped() {
        navigationController?.pushViewController(LikesViewController(), animated: true)
    }
}

// MARK: - UITableViewDataSource

extension HomeScreenViewController: UITableViewDataSource {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        viewModel.posts.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(
            withIdentifier: PostTableViewCell.identifier,
            for: indexPath
        ) as? PostTableViewCell else { return UITableViewCell() }

        cell.configure(with: viewModel.posts[indexPath.row])
        cell.selectionStyle = .none

        // Берём indexPath у таблицы в момент тапа — не захватываем indexPath из замыкания,
        // иначе после вставки/удаления строк он укажет не на тот пост.
        cell.onLikeTapped = { [weak self, weak cell] in
            guard let self, let cell,
                  let current = self.mainView.tableView.indexPath(for: cell) else { return }
            self.viewModel.toggleLike(at: current.row)
            self.mainView.tableView.reloadRows(at: [current], with: .none)
        }

        cell.onCommentTapped = { [weak self, weak cell] in
            guard let self, let cell,
                  let current = self.mainView.tableView.indexPath(for: cell) else { return }
            self.showComments(for: current)
        }

        cell.doubleTapLiked = { [weak self, weak cell] in
            guard let self, let cell,
                  let current = self.mainView.tableView.indexPath(for: cell) else { return }
            // Используем current.row везде — indexPath из cellForRowAt устарел после вставок
            guard !self.viewModel.posts[current.row].isLiked else { return }
            self.viewModel.toggleLike(at: current.row)
            // Обновляем только кнопку лайка — не reloadRows, чтобы не прервать анимацию сердца
            let post = self.viewModel.posts[current.row]
            cell.updateLikeButton(isLiked: post.isLiked, likesCount: post.likesCount)
        }

        return cell
    }
}

// MARK: - UITableViewDelegate

extension HomeScreenViewController: UITableViewDelegate {}

// MARK: - Comments presentation

private extension HomeScreenViewController {

    func showComments(for indexPath: IndexPath) {
        let post = viewModel.posts[indexPath.row]
        let commentVC = CommentViewController(post: post)

        // Когда закроем комменты — обновляем счётчик конкретной ячейки
        commentVC.onCommentsCountUpdated = { [weak self] count in
            guard let self else { return }
            self.viewModel.setCommentsCount(count, at: indexPath.row)
            self.mainView.tableView.reloadRows(at: [indexPath], with: .none)
        }

        let nav = UINavigationController(rootViewController: commentVC)
        nav.modalPresentationStyle = .pageSheet

        if let sheet = nav.sheetPresentationController {
            sheet.detents = [.medium(), .large()]
            sheet.prefersGrabberVisible = true
            sheet.preferredCornerRadius = ComponentMetrics.module * 7
        }

        present(nav, animated: true)
    }
}

// MARK: - PHPickerViewControllerDelegate

extension HomeScreenViewController: PHPickerViewControllerDelegate {

    func picker(_ picker: PHPickerViewController, didFinishPicking results: [PHPickerResult]) {
        // Отмена — возвращаемся с обратной анимацией
        guard let provider = results.first?.itemProvider,
              provider.canLoadObject(ofClass: UIImage.self) else {
            navigationController?.view.layer.add(pushRightTransition, forKey: nil)
            navigationController?.popViewController(animated: false)
            return
        }

        provider.loadObject(ofClass: UIImage.self) { [weak self] image, _ in
            DispatchQueue.main.async {
                guard let self, let image = image as? UIImage else { return }
                let createPostVC = CreatePostViewController(selectedImage: image)
                // ViewModel сам вставит пост в начало ленты и уведомит через onNewPostAdded
                createPostVC.onPostCreated = { [weak self] post in
                    self?.viewModel.addPost(post)
                }
                self.navigationController?.pushViewController(createPostVC, animated: true)
            }
        }
    }
}
