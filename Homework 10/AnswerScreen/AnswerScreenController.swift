import UIKit
import SnapKit

class AnswerScreenController: UIViewController {
   
    var isCorrect = false
//    var selectedOption: String = ""
//    var onClose: (() -> Void)?
//    
    private let resultLabel: UILabel = {
        let label = UILabel()
        label.textAlignment = .center
        label.font = UIFont.systemFont(ofSize: 32, weight: .bold)
        return label
    }()
    
    private let closeButton: UIButton = {
        let button = UIButton()
        button.backgroundColor = .gray
        button.setTitleColor(.white, for: .normal)
        button.setTitle("Продолжить", for: .normal)
        button.layer.cornerRadius = 10
        button.addTarget(self, action: #selector(close), for: .touchUpInside)
        return button
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupUI()
    }
}

private extension AnswerScreenController {
    func setupUI() {
        
        view.backgroundColor = .white
        view.addSubview(resultLabel)
        view.addSubview(closeButton)
        
        resultLabel.text = isCorrect ? "Правильно!" : "Неправильно!"
        resultLabel.textColor = isCorrect ? .green : .red
        
        resultLabel.snp.makeConstraints { make in
            make.top.equalTo(self.view.safeAreaLayoutGuide.snp.top).offset(200)
            make.centerX.equalTo(view)
        }
        
        closeButton.snp.makeConstraints { make in
            make.bottom.equalTo(self.view.safeAreaLayoutGuide).inset(50)
            make.centerX.equalTo(view)
        }
    }
}

private extension AnswerScreenController {
    @objc func close() {
        dismiss(animated: true)
    }
}
