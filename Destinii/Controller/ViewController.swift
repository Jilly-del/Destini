

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var storyLabel: UILabel!
    @IBOutlet weak var choice1Button: UIButton!
    @IBOutlet weak var choice2Button: UIButton!
    var story = StoryBrain()
    
    func UpdateUI(){
        storyLabel.text = story.getTitle()
        choice1Button.setTitle(story.getChoice1(), for: .normal)
        choice2Button.setTitle(story.getChoic2(), for: .normal)
        
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        UpdateUI()
    }
 
    @IBAction func ChoiceMade(_ sender:UIButton) {
        story.nextQuestion(userChoice: sender.currentTitle!)
        UpdateUI()
        
      
    }
    

    
}

