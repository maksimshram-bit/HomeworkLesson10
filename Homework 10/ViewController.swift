import UIKit
import SnapKit

struct Question {
    let question: String
    let options: [String]
    let currentAnswerIndex: Int
}

class ViewController: UIViewController {
    
    private let questions: [Question] = [
        Question(question: "Что будет выведено в консоль?\nvar x = 5\nlet y = x\nx = 10\nprint(y)", options: ["10", "5", "Ошибка компиляции", "nil"], currentAnswerIndex: 1),
        
        Question(question: "Как правильно объявить опциональную строку?", options: ["var name: String", "var name: String?", "var name: Optional<String>", "var name = nil"], currentAnswerIndex: 1),
        
        Question(question: "Какое значение будет у result\nlet result = String(10) + String(5)?", options: ["15", "String(105)", "Ошибка компиляции", "String(15)"], currentAnswerIndex: 1),
        
        Question(question: "Что такое weak var?", options: ["Переменная только для чтения", "Слабая ссылка, предотвращающая retain cycle", "Переменная с низким приоритетом", "Синоним для optional"], currentAnswerIndex: 1),
        
        Question(question: "Что делает этот код?\n[1, 2, 3].map { $0 * 2 }", options: ["Удваивает каждый элемент массива", "Создает массив из двух элементов", "Вызывает ошибку", "Ничего не делает"], currentAnswerIndex: 0),
        
        Question(question: "Какой метод вызывается перед появлением контроллера на экране?", options: ["viewDidLoad()", "viewWillAppear()", "viewDidAppear()", "loadView()"], currentAnswerIndex: 1),
        
        Question(question: "Какой способ НЕ подходит для возврата на предыдущий экран?", options: ["navigationController?.popViewController(animated: true)", "dismiss(animated: true)", "navigationController?.pushViewController(animated: true)", "unwind segue"], currentAnswerIndex: 2),
        
        Question(question: "Что делает navigationController?.popViewController(animated: true)?", options: ["Закрывает приложение", "Возвращает на предыдущий экран", "Добавляет новый контроллер в стек", "Перезагружает текущий контроллер"], currentAnswerIndex: 1),
        
        Question(question: "Какой метод вызывается только один раз за жизнь ViewController?", options: ["viewWillAppear", "viewDidAppear", "viewDidLoad", "viewWillDisappear"], currentAnswerIndex: 2),
        
        Question(question: "Что произойдет при вызове navigationController?.pushViewController(vc, animated: true), если навигационного контроллера нет?", options: ["Приложение упадет (crash)", "Ничего не произойдет (команда проигнорируется)", "Откроется новый контроллер модально", "Вызовется ошибка компиляции"], currentAnswerIndex: 1),
    ]
    
    private var currentQuestionIndex = 0
    
    private let questionLabel: UILabel = {
        let label = UILabel()
        label.textAlignment = .center
        label.numberOfLines = 0
        label.textColor = .black
        label.font = UIFont.systemFont(ofSize: 20, weight: .semibold)
        return label
    }()
    
    private let firstAnswerButton = UIButton()
    private let secondAnswerButton = UIButton()
    private let thirdAnswerButton = UIButton()
    private let fourthAnswerButton = UIButton()
       
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupViews()
        loadQuestion()
    }
}
    
private extension ViewController {
    func setupViews() {
        
        view.backgroundColor = .white
        view.addSubview(questionLabel)
        
        firstAnswerButton.tag = 0
        secondAnswerButton.tag = 1
        thirdAnswerButton.tag = 2
        fourthAnswerButton.tag = 3
        
        let answerButtons = [firstAnswerButton, secondAnswerButton, thirdAnswerButton, fourthAnswerButton]
        for button in answerButtons {
            button.setTitleColor(.black, for: .normal)
            button.backgroundColor = .lightGray
            button.addTarget(self, action: #selector(buttonTapped(_:)), for: .touchUpInside)
            view.addSubview(button)
        }
        
        questionLabel.snp.makeConstraints { (make) in
            make.top.equalTo(self.view.safeAreaLayoutGuide.snp.top).offset(70)
            make.centerX.equalTo(self.view)
            make.width.equalTo(300)
            make.height.equalTo(150)
        }
        
        for (index, button) in answerButtons.enumerated() {
            button.snp.makeConstraints { make in
                make.top.equalTo(questionLabel.snp.bottom).offset(80 + (index * 60))
                make.centerX.equalTo(view)
                make.leading.trailing.equalToSuperview().inset(40)
                make.height.equalTo(40)
            }
        }
    }
    
    func loadQuestion() {
       let currentQuestion = questions[currentQuestionIndex]
        
        questionLabel.text = currentQuestion.question
        
        firstAnswerButton.setTitle(currentQuestion.options[0], for: .normal)
        secondAnswerButton.setTitle(currentQuestion.options[1], for: .normal)
        thirdAnswerButton.setTitle(currentQuestion.options[2], for: .normal)
        fourthAnswerButton.setTitle(currentQuestion.options[3], for: .normal)
    }
}

private extension ViewController {
    @objc func buttonTapped(_ sender: UIButton) {
        let selectedOptionIndex = sender.tag
        let question = questions[currentQuestionIndex]
        
        let answerVC = AnswerScreenController()
        answerVC.isCorrect = selectedOptionIndex == question.currentAnswerIndex
        
        answerVC.selectedOption = question.options[selectedOptionIndex]
        
        if currentQuestionIndex < questions.count - 1 {
            currentQuestionIndex += 1
            loadQuestion()
        } else {
            let resultVC = ResultScreenController()
            
            navigationController?.pushViewController(resultVC, animated: true)
            return
        }
        
        
            present(answerVC, animated: true, completion: nil)
    }
}
    
