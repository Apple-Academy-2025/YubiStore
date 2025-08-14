//
//  learncycleViewController.swift
//  LearnUiKitV2
//
//  Created by Muhamad Alif Anwar on 30/07/25.
//

import UIKit

class learncycleViewController: UIViewController {

    // MARK: - Init
       init() {
           super.init(nibName: nil, bundle: nil)
           print("init() - ViewController dibuat")
       }
       
       required init?(coder: NSCoder) {
           super.init(coder: coder)
           print("init(coder:) - ViewController dibuat dari storyboard")
       }
    
    
    let button = ButtonLargeComp(title: "contoh", color: .blue, textColor: .white)

       // MARK: - Lifecycle
       override func loadView() {
           super.loadView()
           view.backgroundColor = .blue
           
           view.addSubview(button)
           
           button.addTarget(self, action: #selector(didTap), for: .touchUpInside)
            print("loadView() - Membuat view utama")
           button.translatesAutoresizingMaskIntoConstraints = false
           
           NSLayoutConstraint.activate([
            button.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 50),
            
            button.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 50),
           
           ])
       }
    
    @objc func didTap () {
        let homeVC = CartViewController()
        self.navigationController?.pushViewController(homeVC, animated: true)
    }
       override func viewDidLoad() {
           super.viewDidLoad()
           view.backgroundColor = .green
           print("viewDidLoad() - View dimuat, cocok untuk setup UI awal")

       }

       override func viewWillAppear(_ animated: Bool) {
           super.viewWillAppear(animated)
           view.backgroundColor = .yellow
           print("viewWillAppear() - Layar akan muncul")
       }

       override func viewIsAppearing(_ animated: Bool) {
           super.viewIsAppearing(animated)
           view.backgroundColor = .lightGray
           print("viewIsAppearing() - View sudah di hierarchy")
       }

       override func viewWillLayoutSubviews() {
           super.viewWillLayoutSubviews()
           print("viewWillLayoutSubviews() - Sebelum layout subview")
       }

       override func viewDidLayoutSubviews() {
           super.viewDidLayoutSubviews()
           print("viewDidLayoutSubviews() - Setelah layout subview")
       }

       override func viewDidAppear(_ animated: Bool) {
           super.viewDidAppear(animated)
           view.backgroundColor = .purple
           print("viewDidAppear() - Layar sudah tampil sepenuhnya")
       }

       override func viewWillDisappear(_ animated: Bool) {
           super.viewWillDisappear(animated)
           view.backgroundColor = .brown
           print("viewWillDisappear() - Layar akan hilang")
       }

       override func viewDidDisappear(_ animated: Bool) {
           super.viewDidDisappear(animated)
           print("viewDidDisappear() - Layar sudah hilang")
       }

       deinit {
           print("deinit() - ViewController dihapus dari memori")
       }

}
