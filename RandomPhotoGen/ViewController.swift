//
//  ViewController.swift
//  RandomPhotoGen
//
//  Created by Menaka Dilanka on 2025-10-19.
//

import UIKit

class ViewController: UIViewController {
    
    private let imageView : UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        imageView.backgroundColor = .white
        return imageView
        
    }()
    
    private let button : UIButton = {
        let button = UIButton()
        button.backgroundColor = .white
        button.setTitle("Genarate Randon", for: .normal)
        button.setTitleColor(.black, for: .normal)
       return button
    }()
    
    let colors: [UIColor] = [
        .systemRed,
        .systemOrange,
        .systemCyan,
        .systemTeal,
        .systemGray,
        .systemBrown
    ]

    override func viewDidLoad() {
        super.viewDidLoad()
        getRandomImage()
        view.backgroundColor = .systemGray
        view.addSubview(imageView)
        view.addSubview(button)
        imageView.frame = CGRect(x: 0, y: 0, width: 300, height: 300)
        imageView.center = view.center
        button.addTarget(self, action: #selector(didTapOnButton), for: .touchUpInside)
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        button.frame = CGRect(x: 30, y: view.frame.height-150-view.safeAreaInsets.bottom, width: view.frame.size.width - 60, height: 55)
    }
    
    @objc func didTapOnButton(){
        getRandomImage()
        view.backgroundColor = colors.randomElement()
    }
    
    func getRandomImage(){
        let urlString = "https://picsum.photos/300"
        let url = URL(string: urlString)!
        guard let data = try? Data(contentsOf: url) else {
            return
        }
        imageView.image = UIImage(data: data)
    }


}

