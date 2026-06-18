import UIKit
import SnapKit

class ResultScreenController: UIViewController {
    
    private let resultLabel: UILabel = {
        let label = UILabel()
        label.textAlignment = .center
        label.numberOfLines = 0
        label.backgroundColor = .yellow
        label.text = "Поздравляем! Вы завершили викторину!"
        label.font = UIFont.systemFont(ofSize: 40, weight: .bold)
        return label
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
    
        setupResultLabel()
    }
}

private extension ResultScreenController {
    func setupResultLabel() {
        
        view.backgroundColor = .white
        view.addSubview(resultLabel)
        
        resultLabel.snp.makeConstraints { make in
            make.centerY.equalTo(view)
            make.leading.trailing.equalTo(view).inset(30)
        }
    }
}
