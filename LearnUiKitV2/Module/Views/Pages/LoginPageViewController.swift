//
//  LoginPageViewController.swift
//  LearnUiKitV2
//
//  Created by Muhamad Alif Anwar on 22/07/25.
//

import UIKit

class LoginPageViewController: UIViewController {
    /**
     
     "username":"johnd"
     "password":"m38rmF$"
     */
    
    private let loginController = LoginController()
    
    // MARK: - UI Components
    private let cardView = UIView()
    
    private let logoImageView = UIImageView(image: UIImage(named: "logo"))
    
    private let welcomeLabel: UILabel = {
        let label = UILabel()
        label.text = "Welcome back"
        label.font = AppFont.title2
        return label
    }()
    
    private let subtextLabel: UILabel = {
        let label = UILabel()
        label.text = "We’re happy to see you again. Enter your username address and password."
        label.font = AppFont.body
        label.textColor = .darkGray
        label.numberOfLines = 0
        return label
    }()
    
    private let formContainerView = UIView()
    private let emailTextField: UITextField = {
        let textField = UITextField()
        textField.placeholder = "username"
        textField.borderStyle = .roundedRect
        textField.autocapitalizationType = .none
        return textField
    }()
    private let passwordTextField: UITextField = {
        let textField = UITextField()
        textField.placeholder = "Password"
        textField.borderStyle = .roundedRect
        textField.isSecureTextEntry = true
        return textField
    }()
    private let loginButton = ButtonLargeComp(title: "Log in", color: .accent, textColor: .black)
    
    private let forgotPasswordButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Forgot password?", for: .normal)
        button.setTitleColor(.black, for: .normal)
        button.titleLabel?.font = AppFont.body
        return button
    }()
    private let dividerLabel: UILabel = {
        let label = UILabel()
        label.text = "or"
        label.textColor = .darkGray
        label.font = AppFont.body
        return label
    }()
    private let createAccountButton = ButtonLargeComp(title: "Create an Account", color: .black, textColor: .white)
    
    
    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        addDismissKeyboardGesture()
        setupCardView()
        setupForm()
        setupFooter()
    }
    
    
    // MARK: - Setup Functions
    private func setupCardView() {
        cardView.translatesAutoresizingMaskIntoConstraints = false
        logoImageView.contentMode = .scaleAspectFit
        logoImageView.translatesAutoresizingMaskIntoConstraints = false
        welcomeLabel.translatesAutoresizingMaskIntoConstraints = false
        subtextLabel.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(cardView)
        cardView.addSubview(logoImageView)
        cardView.addSubview(welcomeLabel)
        cardView.addSubview(subtextLabel)
        
        NSLayoutConstraint.activate([
            cardView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 5),
            cardView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            cardView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            cardView.heightAnchor.constraint(equalToConstant: 150),
            
            logoImageView.topAnchor.constraint(equalTo: cardView.topAnchor),
            logoImageView.leadingAnchor.constraint(equalTo: cardView.leadingAnchor),
            logoImageView.widthAnchor.constraint(equalToConstant: 50),
            logoImageView.heightAnchor.constraint(equalToConstant: 50),
            
            welcomeLabel.topAnchor.constraint(equalTo: logoImageView.bottomAnchor, constant: 20),
            welcomeLabel.leadingAnchor.constraint(equalTo: cardView.leadingAnchor),
            
            subtextLabel.topAnchor.constraint(equalTo: welcomeLabel.bottomAnchor, constant: 8),
            subtextLabel.leadingAnchor.constraint(equalTo: cardView.leadingAnchor),
            subtextLabel.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -20)
        ])
    }
    
    private func setupForm() {
        formContainerView.translatesAutoresizingMaskIntoConstraints = false
        emailTextField.translatesAutoresizingMaskIntoConstraints = false
        passwordTextField.translatesAutoresizingMaskIntoConstraints = false
        loginButton.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(formContainerView)
        formContainerView.addSubview(emailTextField)
        formContainerView.addSubview(passwordTextField)
        formContainerView.addSubview(loginButton)
        
        loginButton.addTarget(self, action: #selector(didTapLogin), for: .touchUpInside)
        
        NSLayoutConstraint.activate([
            formContainerView.topAnchor.constraint(equalTo: cardView.bottomAnchor, constant: 30),
            formContainerView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            formContainerView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            
            emailTextField.topAnchor.constraint(equalTo: formContainerView.topAnchor, constant: 20),
            emailTextField.leadingAnchor.constraint(equalTo: formContainerView.leadingAnchor),
            emailTextField.trailingAnchor.constraint(equalTo: formContainerView.trailingAnchor),
            emailTextField.heightAnchor.constraint(equalToConstant: 44),
            
            passwordTextField.topAnchor.constraint(equalTo: emailTextField.bottomAnchor, constant: 15),
            passwordTextField.leadingAnchor.constraint(equalTo: emailTextField.leadingAnchor),
            passwordTextField.trailingAnchor.constraint(equalTo: emailTextField.trailingAnchor),
            passwordTextField.heightAnchor.constraint(equalToConstant: 44),
            
            loginButton.topAnchor.constraint(equalTo: passwordTextField.bottomAnchor, constant: 20),
            loginButton.leadingAnchor.constraint(equalTo: emailTextField.leadingAnchor),
            loginButton.trailingAnchor.constraint(equalTo: emailTextField.trailingAnchor),
            loginButton.heightAnchor.constraint(equalToConstant: 50),
            loginButton.bottomAnchor.constraint(equalTo: formContainerView.bottomAnchor, constant: -20)
        ])
    }
    
    private func setupFooter() {
        forgotPasswordButton.translatesAutoresizingMaskIntoConstraints = false
        dividerLabel.translatesAutoresizingMaskIntoConstraints = false
        createAccountButton.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(forgotPasswordButton)
        view.addSubview(dividerLabel)
        view.addSubview(createAccountButton)
        
        NSLayoutConstraint.activate([
            forgotPasswordButton.topAnchor.constraint(equalTo: formContainerView.bottomAnchor, constant: 20),
            forgotPasswordButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            dividerLabel.topAnchor.constraint(equalTo: forgotPasswordButton.bottomAnchor, constant: 10),
            dividerLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            createAccountButton.topAnchor.constraint(equalTo: dividerLabel.bottomAnchor, constant: 15),
            createAccountButton.leadingAnchor.constraint(equalTo: formContainerView.leadingAnchor),
            createAccountButton.trailingAnchor.constraint(equalTo: formContainerView.trailingAnchor),
            createAccountButton.heightAnchor.constraint(equalToConstant: 50)
        ])
    }
    
    // MARK: - Actions
    
    @objc private func dismissKeyboard() {
        view.endEditing(true)
    }
    
    private func addDismissKeyboardGesture() {
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(dismissKeyboard))
        tapGesture.cancelsTouchesInView = false
        view.addGestureRecognizer(tapGesture)
    }
    
    @objc private func didTapLogin() {
            guard let username = emailTextField.text, !username.isEmpty,
                  let password = passwordTextField.text, !password.isEmpty else {
                print("Username or password is empty")
                return
            }
            
            loginController.login(username: username, password: password) { [weak self] success, errorMessage in
                DispatchQueue.main.async {
                    if success {
                        let homeVC = HomepageViewController()
                        UserDefaults.standard.set(true, forKey: "isLoggedIn")
                        self?.navigationController?.pushViewController(homeVC, animated: true)
                    } else {
                        self?.showAlert(message: errorMessage ?? "Login failed")
                    }
                }
            }
        }
        
        private func showAlert(message: String) {
            let alert = UIAlertController(title: "Error", message: "your password is wrong \(message)", preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "Ok", style: .default))
            present(alert, animated: true)
        }
}
