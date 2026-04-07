
//Handler Version - V4.0.5

import UIKit
class AppProtecttBottomViewController: UIViewController, UITextViewDelegate {
    
    // Theme Configuration Properties
    internal static var customFontName: String?
    internal static var customTextColor: UIColor?
    internal static var customPrimaryColor: UIColor?
    internal static var customSecondaryColor: UIColor?
    internal static var customBackgroundColor: UIColor?
    
    let harmfullRuleId = [78,2008,2009,2017,2018]
    private let containerView: UIView = {
        let view = UIView()
        view.backgroundColor = .black
        view.alpha = 0.6
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private let mainAlertView: UIView = {
        let view = UIView()
        view.backgroundColor = .whiteColor
        view.translatesAutoresizingMaskIntoConstraints = false
        view.layer.cornerRadius = 10
        view.layer.masksToBounds = true
        return view
    }()
    
    private let topView: UIView = {
        let view = UIView()
        view.backgroundColor = .mainThemeColor
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private let topWarningImageView: UIImageView = {
        let imageView = UIImageView()
        if #available(iOS 13.0, *) {
            imageView.image = UIImage(systemName: "exclamationmark.triangle.fill")
        }
        imageView.tintColor = .whiteColor
        imageView.contentMode = .scaleAspectFit
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()
    
    private let issuesLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.appFont(size: 20, weight: .bold)
        label.textColor = .appTextColor(defaultColor: .whiteColor)
        label.textAlignment = .center
        label.text = "Security alert!"
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let secIssuesLabel: UILabel = {
        let label = UILabel()
//        label.text = "Your device is found to have security issues."
        label.font = UIFont.appFont(size: 14, weight: .medium)
        label.textColor = .appTextColor(defaultColor: .whiteColor)
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    

    private let reviewContainerView: UIView = {
        let view = UIView()
        view.backgroundColor = .whiteColor
        view.layer.cornerRadius = 8 // Set corner radius
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private let reviewLabel: UILabel = {
        let label = UILabel()
        label.text = "It is recommended to review and fix the issues"
        label.font = UIFont.appFont(size: 12)
        label.textColor = .mainThemeColor
        label.textAlignment = .center
        label.backgroundColor = .clear // Use a transparent background for the label
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    let infoViewBackButton: UIButton = {
        let button = UIButton(type: .system)
        if #available(iOS 13.0, *) {
            let config = UIImage.SymbolConfiguration(pointSize: 24, weight: .medium)
            let image = UIImage(systemName: "chevron.left.circle", withConfiguration: config)
            button.setImage(image, for: .normal)
        } else {
            let image = UIImage(named: "AppProtecttBackButton")?.withRenderingMode(.alwaysTemplate)
            button.setImage(image, for: .normal)
        }
        button.tintColor = .appTextColor(defaultColor: .mainThemeColor)
        button.backgroundColor = .clear
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    private let overAllVulnerabilityTableView: UITableView = {
        let tableView = UITableView()
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.backgroundColor = .whiteColor
        tableView.layer.cornerRadius = 10
        return tableView
    }()
    
    let bottomCheckoxBackgroundView: UIView = {
        let view = UIView()
        view.backgroundColor = .whiteColor
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    //overall alert proceed button
    let overAllSkipVulnerabilityButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Proceed", for: .normal)
        button.backgroundColor = .whiteColor
        button.setTitleColor(.mainThemeColor, for: .normal)
        button.tintColor = .mainThemeColor
        button.layer.borderColor = UIColor.mainThemeColor.cgColor
        button.layer.borderWidth = 2
        button.titleLabel?.font = UIFont.appFont(size: 16, weight: .bold)
        button.layer.cornerRadius = 8
        button.isHidden = false
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
   
    lazy var closeAppButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Close App", for: .normal)
        button.backgroundColor = .whiteColor
        button.setTitleColor(.mainThemeColor, for: .normal)
        button.tintColor = .mainThemeColor
        button.titleLabel?.font = UIFont.appFont(size: 20, weight: .bold)
        button.layer.cornerRadius = 5
        button.layer.borderWidth = 2 // Adjust thickness of the outline
        button.layer.borderColor = UIColor.mainThemeColor.cgColor //
        button.isHidden = false
        button.translatesAutoresizingMaskIntoConstraints = false
        button.addTarget(self, action: #selector(handleCloseAppAction), for: .touchUpInside)
        return button
    }()

    // White background behind the bottom action buttons so scroll content never shows through.
    private let bottomActionBackgroundView: UIView = {
        let view = UIView()
        view.backgroundColor = .whiteColor
        view.translatesAutoresizingMaskIntoConstraints = false
        view.clipsToBounds = true
        view.isHidden = true
        return view
    }()
    
    lazy var contentButtonStackView: UIStackView = {
        let spacer = UIView()
        let buttonsViews = UIView()
        buttonsViews.heightAnchor.constraint(equalToConstant: 80).isActive = true
        let buttonsStackView = UIStackView(arrangedSubviews: [stackInfoViewSkipButton,closeAppButton])
        buttonsStackView.axis = .horizontal
        buttonsStackView.spacing = 8.0
        buttonsViews.addSubview(buttonsStackView)
        buttonsStackView.translatesAutoresizingMaskIntoConstraints = false
        buttonsStackView.distribution = .fillEqually

        return buttonsStackView
    }()
    
    @objc func handleCloseAppAction()  {
        exit(0)
    }

    
    // MARK: - Main Info view Variables
    lazy var dimmedView: UIView = {
        let view = UIView()
        view.backgroundColor = .black
        view.alpha = 0.6
        return view
    }()
    
    lazy var scrollView: UIScrollView = {
        let view = UIScrollView()
        view.backgroundColor = .whiteColor
        view.layer.cornerRadius = 20
        return view
    }()
    
    lazy var contentView: UIView = {
        let view = UIView()
        view.layer.cornerRadius = 5
        view.layer.maskedCorners = [.layerMinXMinYCorner, .layerMaxXMinYCorner]
        view.backgroundColor = .whiteColor
        return view
    }()
    
    private let infoViewTableView: UITableView = {
        let tableView = UITableView()
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.backgroundColor = .clear
        tableView.layer.cornerRadius = 10
        return tableView
    }()
    
    let acceptMessageView1: UIView = {
        let view = UIView()
        return view
    }()
    
    let acceptMessageView2: UIView = {
        let view = UIView()
        return view
    }()
    
    private lazy var acceptImageView1: UIImageView = {
        let imageView = UIImageView()
        imageView.image = UIImage(named: "AppProtecttunselect")
        imageView.contentMode = .scaleAspectFit
        imageView.isUserInteractionEnabled = true
        imageView.tintColor = .mainThemeColor
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()
    
    private lazy var acceptImageView2: UIImageView = {
        let imageView = UIImageView()
        imageView.image = UIImage(named: "AppProtecttunselect")
        imageView.contentMode = .scaleAspectFit
        imageView.isUserInteractionEnabled = true
        imageView.tintColor = .mainThemeColor
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()
    
    let infoViewSkipButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Close App", for: .normal)
        button.setTitleColor(.mainThemeColor, for: .normal)
        button.backgroundColor = .whiteColor
        button.tintColor = .mainThemeColor
        button.titleLabel?.font = UIFont.appFont(size: 18, weight: .bold)
        button.layer.cornerRadius = 8
        button.layer.borderWidth = 2
        button.layer.borderColor = UIColor.mainThemeColor.cgColor
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    let stackInfoViewSkipButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Proceed", for: .normal)
        button.setTitleColor(.mainThemeColor, for: .normal)
        button.backgroundColor = .whiteColor
        button.tintColor = .mainThemeColor
        button.titleLabel?.font = UIFont.appFont(size: 18, weight: .bold)
        button.layer.cornerRadius = 8
        button.layer.borderWidth = 2
        button.layer.borderColor = UIColor.mainThemeColor.cgColor
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    let separatorViewForButton: UIView = {
        let view = UIView()
        view.backgroundColor = .clear //UIColor(red: 226, green: 226, blue: 226)
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    let acceptMessageStackViewContainer: UIStackView = {
        let view = UIStackView()
        view.axis = .vertical
        view.spacing = 8
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    let infoViewCheckboxView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    
    let infoViewCheckboxButton: UIButton = {
        let button = UIButton(type: .system)
        if #available(iOS 13.0, *) {
            button.setImage(UIImage(systemName: "square"), for: .normal)
            button.setImage(UIImage(systemName: "checkmark"), for: .selected)
        } else {
            // Fallback on earlier versions
        }
        button.tintColor = .mainThemeColor
        button.addTarget(self, action: #selector(infoViewCheckboxButtonTapped(_:)), for: .touchUpInside)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    let infoViewCheckboxLabel: UILabel = {
        let label = UILabel()
        label.textColor = .appTextColor(defaultColor: .labelColor)
        label.numberOfLines = 0
        label.font = UIFont.appFont(size: 14)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    var tableViewHeightConstraint: NSLayoutConstraint?
    private var popupViewHeightConstraint: NSLayoutConstraint!
    private var scrollViewHeightConstraint: NSLayoutConstraint!
    private var popupViewwidthConstraint : NSLayoutConstraint!
    private var scrollViewwidthConstraint: NSLayoutConstraint?
    private var tableViewHeight = NSLayoutConstraint()
    private var initialScrollViewHeight : CGFloat = 600
    private let initialPopupViewHeight: CGFloat = 550
    private var screenHeight = UIScreen.main.bounds.height
    
    private var allScannedList = [[AnyHashable:Any]]()
    private var skippedItems: [[AnyHashable: Any]] = []
    private var allHarmAppsList = [[AnyHashable:Any]]()
    private var adaptiveConfigValue = [[AnyHashable:Any]]()
    private var BlockHarmAppsList = [[AnyHashable:Any]]()
    private var WarningHarmAppsList = [[AnyHashable:Any]]()
    private var installHarmFulAppList = [String]()
    private var installHarmFulAppNameList : [(String , String)] = []
    private var installedApps: [(String)] = []
    
    private var alertTitleString = ""
    private var ruleAction = ""
    private var alertMessageString = ""
    private var alertShortMessageString = ""
    private var alertrecommendationString = ""
    private var alertadaptiveFlagString = ""
    private var alertActionString = ""
    private var alertYesMessageString = ""
    private var alertNoMessageString = ""
    private var alertVerifycationMessageString = ""
    private var alertDescriptionString = ""
    private var alertTimePeriodString = ""
    private var alertRedirecturl = ""
    
    private var skipAlertDays = 1
    private var ruleId = 0
    private var alertRuleId = 0
    private var selectedRowIndex: Int?
    
    private var isAccepted = false
    private var isYesSelected = false
    private var isMainAlertViewDisplayed = false
    private var warnalertFlag = false
    private var isTimerRunning = false
    private var isBlockView = false
    private var isScreenMirroringDetected = false
    private var isInfoView = false
    private var iscloseAlertShown = false
    private var isCountdownTimerRunning = false
    
    private var countdownTimer: Timer?
    private var countdownTime = 3
    private var lastCheckboxClickTimestamp: TimeInterval = 0
    private var userDefaults = UserDefaults.standard
    private var contentSizeObservation: NSKeyValueObservation?
     var isCloseAction = false
    private var isRiskAccepted = false
     
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        if #available(iOS 13.0, *) {
            
            NotificationCenter.default.addObserver(self, selector: #selector(didActive), name: UIScene.didActivateNotification, object: nil)
        }else {}
        let initialScrollViewHeightCon = calculateInitialScrollViewHeights()
        
        scrollViewHeightConstraint = scrollView.heightAnchor.constraint(equalToConstant: initialScrollViewHeightCon)
        scrollViewHeightConstraint.isActive = true
        mainViewUIConfig()
        getAllScannedListValue()
    }
    
    func didTriggerAlertFunction() {
        getAllScannedListValue()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        DispatchQueue.main.asyncAfter(deadline: .now() + 4.0) {
            self.getAllScannedListValue()
        }
    }
    
    static func preventScreenshotDuringCall() {
        
        if let window = UIApplication.shared.windows.first {
            if window.viewWithTag(0xDADBF) ==  nil {
                window.tag = 0xDADBF
                AppProtecttHandler.preventScreenShot(preventSSPWindow: window, statusFlagSSP: "0")
            } else {
                AppProtecttHandler.preventScreenShot(preventSSPWindow: window, statusFlagSSP: "1")
            }
        } else {
        }
    }
    static func allowScreenshotWhenCallEnded() {
           if let window = UIApplication.shared.windows.first {
               if let foundView = window.viewWithTag(0xDADBF) {
                    AppProtecttHandler.preventScreenShot(preventSSPWindow: window, statusFlagSSP: "2")
               } else {
               }
           }
       }
    
    func mainViewUIConfig()  {
        containerView.isHidden = false
        view.addSubview(containerView)
        let initialPopupViewHeight = calculateInitialPopupViewHeight()
        
        popupViewHeightConstraint = containerView.heightAnchor.constraint(equalToConstant: UIScreen.main.bounds.height)
        popupViewwidthConstraint = containerView.widthAnchor.constraint(equalToConstant: UIScreen.main.bounds.width)
        popupViewHeightConstraint.isActive = true
        popupViewwidthConstraint.isActive = true
        
        NSLayoutConstraint.activate([
            containerView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            containerView.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
        
        view.addSubview(mainAlertView)
        
        popupViewHeightConstraint = mainAlertView.heightAnchor.constraint(equalToConstant: initialPopupViewHeight)
        popupViewwidthConstraint = mainAlertView.widthAnchor.constraint(equalToConstant: UIScreen.main.bounds.width)
        popupViewHeightConstraint.isActive = true
        popupViewwidthConstraint.isActive = true
        
        NSLayoutConstraint.activate([
            mainAlertView.leadingAnchor.constraint(equalTo: containerView.leadingAnchor),
            mainAlertView.trailingAnchor.constraint(equalTo: containerView.trailingAnchor),
            mainAlertView.bottomAnchor.constraint(equalTo: containerView.bottomAnchor)
        ])
        mainAlertView.addSubview(topView)
        
        NSLayoutConstraint.activate([
            topView.leadingAnchor.constraint(equalTo: mainAlertView.leadingAnchor),
            topView.trailingAnchor.constraint(equalTo: mainAlertView.trailingAnchor),
            topView.topAnchor.constraint(equalTo: mainAlertView.topAnchor),
            topView.heightAnchor.constraint(equalToConstant: 180)
        ])
        
        topView.addSubview(topWarningImageView)
        topView.addSubview(issuesLabel)
        topView.addSubview(secIssuesLabel)
        topView.addSubview(reviewContainerView)
        reviewContainerView.addSubview(reviewLabel)
        
        NSLayoutConstraint.activate(
[
            topWarningImageView.topAnchor.constraint(equalTo: topView.topAnchor, constant: 16),
            topWarningImageView.centerXAnchor.constraint(equalTo: topView.centerXAnchor),
            topWarningImageView.widthAnchor.constraint(equalToConstant: 48),
            topWarningImageView.heightAnchor.constraint(equalToConstant: 48),
            
            issuesLabel.topAnchor
                .constraint(equalTo: topWarningImageView.bottomAnchor, constant: 12),
            issuesLabel.centerXAnchor.constraint(equalTo: topView.centerXAnchor),
            issuesLabel.leadingAnchor.constraint(greaterThanOrEqualTo: topView.leadingAnchor, constant: 20),
            issuesLabel.trailingAnchor.constraint(lessThanOrEqualTo: topView.trailingAnchor, constant: -20),
            
            secIssuesLabel.topAnchor.constraint(equalTo: issuesLabel.bottomAnchor, constant: 4),
            secIssuesLabel.centerXAnchor.constraint(equalTo: topView.centerXAnchor),
            secIssuesLabel.leadingAnchor.constraint(greaterThanOrEqualTo: topView.leadingAnchor, constant: 20),
            secIssuesLabel.trailingAnchor.constraint(lessThanOrEqualTo: topView.trailingAnchor, constant: -20),
            
            reviewContainerView.leadingAnchor.constraint(equalTo: topView.leadingAnchor, constant: 20),
            reviewContainerView.trailingAnchor.constraint(equalTo: topView.trailingAnchor, constant: -20),
            reviewContainerView.topAnchor
                .constraint(equalTo: secIssuesLabel.bottomAnchor, constant: 20),
            reviewContainerView.bottomAnchor
                .constraint(equalTo: topView.bottomAnchor, constant: -8),
            
            reviewLabel.leadingAnchor.constraint(equalTo: reviewContainerView.leadingAnchor, constant: 3),
 // Padding inside the container
            reviewLabel.trailingAnchor.constraint(equalTo: reviewContainerView.trailingAnchor, constant: -3),
            reviewLabel.topAnchor
                .constraint(
                    equalTo: reviewContainerView.topAnchor,
                    constant: 8
                ),
            reviewLabel.bottomAnchor
                .constraint(
                    equalTo: reviewContainerView.bottomAnchor,
                    constant: -8
                )
            
        ]
)
        
        mainAlertView.addSubview(overAllVulnerabilityTableView)
        
        overAllVulnerabilityTableView.delegate = self
        overAllVulnerabilityTableView.backgroundColor = .whiteColor
        overAllVulnerabilityTableView.dataSource = self
        overAllVulnerabilityTableView.separatorStyle = .none
        overAllVulnerabilityTableView.register(UITableViewCell.self, forCellReuseIdentifier: "Cell")
      
        NSLayoutConstraint.activate([
            overAllVulnerabilityTableView.topAnchor.constraint(equalTo: topView.bottomAnchor, constant: 10),
            overAllVulnerabilityTableView.leadingAnchor.constraint(equalTo: mainAlertView.leadingAnchor),
            overAllVulnerabilityTableView.trailingAnchor.constraint(equalTo: mainAlertView.trailingAnchor),
            // Tighten spacing so the checkbox footer sits closer to the bottom button.
            overAllVulnerabilityTableView.bottomAnchor.constraint(equalTo: mainAlertView.bottomAnchor, constant: -85)
        ])
        mainAlertView.addSubview(bottomCheckoxBackgroundView)
        
        NSLayoutConstraint.activate([
            bottomCheckoxBackgroundView.leadingAnchor.constraint(equalTo: mainAlertView.leadingAnchor),
            bottomCheckoxBackgroundView.trailingAnchor.constraint(equalTo: mainAlertView.trailingAnchor),
            bottomCheckoxBackgroundView.bottomAnchor.constraint(equalTo: mainAlertView.bottomAnchor,constant: -10),
            bottomCheckoxBackgroundView.heightAnchor.constraint(equalToConstant: 70)
        ])
        
        bottomCheckoxBackgroundView.addSubview(overAllSkipVulnerabilityButton)
        bottomCheckoxBackgroundView.addSubview(separatorViewForButton)
        overAllSkipVulnerabilityButton.addTarget(self, action: #selector(overAllSkipVulnerabilityButtonTapped(_:)), for: .touchUpInside)
        
        NSLayoutConstraint.activate([overAllSkipVulnerabilityButton.leadingAnchor.constraint(equalTo: bottomCheckoxBackgroundView.leadingAnchor, constant: 20),     overAllSkipVulnerabilityButton.trailingAnchor.constraint(equalTo: bottomCheckoxBackgroundView.trailingAnchor, constant: -20),     overAllSkipVulnerabilityButton.centerYAnchor.constraint(equalTo: bottomCheckoxBackgroundView.centerYAnchor),     overAllSkipVulnerabilityButton.heightAnchor.constraint(equalToConstant: 56),
            separatorViewForButton.leadingAnchor.constraint(equalTo:  bottomCheckoxBackgroundView.leadingAnchor, constant: 0),
            separatorViewForButton.trailingAnchor.constraint(equalTo: bottomCheckoxBackgroundView.trailingAnchor, constant: 0),
                                     separatorViewForButton.bottomAnchor
            .constraint(equalTo: overAllSkipVulnerabilityButton.topAnchor, constant: -2
                       ),
                                     separatorViewForButton.heightAnchor.constraint(equalToConstant: 1)
                                     
                                    ])
        mainAlertView.isHidden = false
        
    }
    
    func updateButtonUI() {
        if infoViewSkipButton.currentTitle == "Proceed" {
            
            view.addSubview(contentButtonStackView)
            
            NSLayoutConstraint.activate([
                contentButtonStackView.leadingAnchor.constraint(equalTo:  dimmedView.leadingAnchor, constant: 16),
                contentButtonStackView.trailingAnchor.constraint(equalTo: dimmedView.trailingAnchor, constant: -16),
                contentButtonStackView.bottomAnchor.constraint(equalTo: dimmedView.bottomAnchor, constant: -15),
                contentButtonStackView.heightAnchor.constraint(equalToConstant: 50)
            ])
        }else{
            view.addSubview(infoViewSkipButton)
            NSLayoutConstraint.activate(
                [
                    
                    
                    infoViewSkipButton.leadingAnchor.constraint(equalTo:  dimmedView.leadingAnchor, constant: 16),
                    infoViewSkipButton.trailingAnchor.constraint(equalTo: dimmedView.trailingAnchor, constant: -16),
                    infoViewSkipButton.bottomAnchor.constraint(equalTo: dimmedView.bottomAnchor, constant: -15
                                                              ),
                    infoViewSkipButton.heightAnchor.constraint(equalToConstant: 56),
                    
                    
                ]
            )
        }
    }
}

// MARK: - Info View UI Setup Extension

extension AppProtecttBottomViewController {
   
    func resetAll()  {
        alertRuleId = 0
        alertTitleString = ""
        alertMessageString = ""
        alertShortMessageString = ""
        alertrecommendationString = ""
        alertadaptiveFlagString = ""
        alertActionString = ""
        alertYesMessageString = ""
        alertNoMessageString = ""
        alertVerifycationMessageString = ""
        alertDescriptionString = ""
        alertTimePeriodString = ""
        mainAlertView.isHidden = true
        containerView.isHidden = true
        scrollView.isHidden = true
        dimmedView.isHidden = true
        bottomActionBackgroundView.isHidden = true
        alertRedirecturl = ""
        infoViewSkipButton.isHidden = true
        contentButtonStackView.isHidden = true
        acceptMessageStackViewContainer.subviews.forEach { $0.removeFromSuperview() }
        self.dismiss(animated: false, completion: nil)
    }
    
    
    func updateTableViewHeight() {
        let cellHeight = CGFloat(installHarmFulAppNameList.count * 30)

        // Remove the old constraint before adding a new one
        tableViewHeightConstraint?.isActive = false
        tableViewHeightConstraint = infoViewTableView.heightAnchor.constraint(equalToConstant: cellHeight)
        tableViewHeightConstraint?.isActive = true
    }
    
    func infoViewInitialSetUp(selectedIndex: Int)  {
        var currentIndex: Int?
        scrollViewHeightConstraint.isActive = false
        
        if selectedIndex >= allScannedList.count {
            for (index, data) in allScannedList.enumerated() {
                if let action = data["ruleaction"], action as? String == "Block" {
                    currentIndex = index
                }
                if let action = data["ruleaction"], action as? String == "Close" {
                    currentIndex = index
                }
            }
        } else {
            currentIndex = selectedIndex
        }
        
        if let currentIndex = currentIndex,
           let adaptiveFlag = allScannedList[currentIndex]["adaptiveFlag"] as? String {
            let ruleid = allScannedList[currentIndex]["ruleid"] as? Int
            let fixedPopupHeight = UIScreen.main.bounds.height * 0.5
            if adaptiveFlag == "Y" {
                if harmfullRuleId.contains(ruleid ?? 0) {
                    replaceScrollViewHeightConstraint(constant: fixedPopupHeight)
                } else {
                    replaceScrollViewHeightConstraint(constant: fixedPopupHeight)
                }
            } else {
                if harmfullRuleId.contains(ruleid ?? 0) {
                    replaceScrollViewHeightConstraint(constant: fixedPopupHeight)
                } else {
                    replaceScrollViewHeightConstraint(constant: fixedPopupHeight)
                }
            }
            view.layoutIfNeeded()
        }
        
        DispatchQueue.main.async { [weak self] in
            guard let self = self else { return }
            if allScannedList.count == 0 {
                resetAll()
                return
            }
            acceptMessageStackViewContainer.subviews.forEach { $0.removeFromSuperview() }
            
            let selectedData = allScannedList[currentIndex ?? 0]
            alertTitleString = selectedData["title"] as? String ?? ""
            alertMessageString = selectedData["msg"] as? String ?? ""
            alertActionString = selectedData["ruleaction"] as? String ?? ""
            alertShortMessageString = selectedData["shortdescription"] as? String ?? ""
            alertrecommendationString = selectedData["recommendation"] as? String ?? ""
            alertadaptiveFlagString = selectedData["adaptiveFlag"] as? String ?? ""
            alertRuleId = selectedData["ruleid"] as? Int ?? 0
            
            alertVerifycationMessageString = selectedData["conditionaltitle"] as? String ?? ""
            alertNoMessageString = selectedData["nomessage"] as? String ?? ""
            alertYesMessageString = selectedData["yesmessage"] as? String ?? ""
            alertTimePeriodString = selectedData["conditionalmsg"] as? String ?? ""
            alertRedirecturl = "https://www.protectt.ai/"//selectedData["redirecturl"] as? String ?? "www.google.com"
            
            if alertadaptiveFlagString == "Y"{
                warnalertFlag = true
                acceptMessageStackViewContainer.isHidden = false
                infoViewSkipButton.setTitle("Proceed", for: .normal)
                infoViewSkipButton.isHidden = true
                contentButtonStackView.isHidden = true
            }else{
                warnalertFlag = true
                acceptMessageStackViewContainer.isHidden = false
                infoViewSkipButton.setTitle("Proceed", for: .normal)
                infoViewSkipButton.isHidden = false
                contentButtonStackView.isHidden = false
            }
            if alertActionString == "Block" {
                infoViewSkipButton.setTitle("Close App", for: .normal)
                infoViewSkipButton.isHidden = false
                contentButtonStackView.isHidden = false
                infoViewCheckboxView.isHidden = true
                infoViewBackButton.isHidden = true
            } else if alertActionString  == "Close" {
                iscloseAlertShown = true
                infoViewSkipButton.setTitle("Close App", for: .normal)
                infoViewSkipButton.isHidden = false
                contentButtonStackView.isHidden = false
                infoViewCheckboxView.isHidden = true
                infoViewBackButton.isHidden = true
                startCountdownTimer()
                
            }else {
                infoViewCheckboxView.isHidden = true
                if warnalertFlag == false{
                    infoViewBackButton.isHidden = false
                }
                infoViewSkipButton.isHidden = false
                contentButtonStackView.isHidden = false
                infoViewBackButton.isHidden = false
            }
            if alertadaptiveFlagString == "Y"{
                
                infoViewSkipButton.isHidden = true
                contentButtonStackView.isHidden = true
            }else{
                
                infoViewSkipButton.isHidden = false
                contentButtonStackView.isHidden = false
            }
            
            if allScannedList.count == 1{
                infoViewBackButton.isHidden = true
            }
            infoViewBackButton.addTarget(self, action: #selector(infoViewBackButtonTapped), for: .touchUpInside)
            acceptMessageView1.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(yesImageViewTapped)))
            acceptMessageView2.addGestureRecognizer(UITapGestureRecognizer(target: self, action: #selector(noImageViewTapped)))
            isYesSelected = false
            acceptImageView1.image = UIImage(named: "AppProtecttunselect")
            acceptImageView2.image = UIImage(named: "AppProtecttunselect")
            infoViewSkipButton.addTarget(self, action: #selector(infoviewSkipButtonTapped), for: .touchUpInside)
            stackInfoViewSkipButton.addTarget(self, action: #selector(infoviewSkipButtonTapped), for: .touchUpInside)
            dimmedView.isHidden = false
            if dimmedView.superview == nil {
                view.addSubview(dimmedView)
                dimmedView.translatesAutoresizingMaskIntoConstraints = false
                let dimmedHeightConstraint = dimmedView.heightAnchor.constraint(equalToConstant: UIScreen.main.bounds.height)
                let dimmedWidthConstraint = dimmedView.widthAnchor.constraint(equalToConstant: UIScreen.main.bounds.width)
                NSLayoutConstraint.activate([dimmedHeightConstraint, dimmedWidthConstraint])
                NSLayoutConstraint.activate([
                    dimmedView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
                    dimmedView.centerYAnchor.constraint(equalTo: view.centerYAnchor)
                ])
            }
            let initialScrollViewHeight = calculateInitialScrollViewHeights()

            if scrollView.superview == nil {
                scrollView.translatesAutoresizingMaskIntoConstraints = false
                view.addSubview(scrollView)
                NSLayoutConstraint.activate([
                    scrollView.leadingAnchor.constraint(equalTo: dimmedView.leadingAnchor),
                    scrollView.trailingAnchor.constraint(equalTo: dimmedView.trailingAnchor),
                    scrollView.bottomAnchor.constraint(equalTo: dimmedView.bottomAnchor)
                ])
            }
            scrollView.isHidden = false
            self.replaceScrollViewHeightConstraint(constant: initialScrollViewHeight)
            scrollViewwidthConstraint?.isActive = false
            scrollViewwidthConstraint = scrollView.widthAnchor.constraint(equalToConstant: UIScreen.main.bounds.width)
            scrollViewwidthConstraint?.isActive = true

            if contentView.superview == nil {
                contentView.translatesAutoresizingMaskIntoConstraints = false
                scrollView.addSubview(contentView)
                NSLayoutConstraint.activate([
                    contentView.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor),
                    contentView.leadingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.leadingAnchor),
                    contentView.trailingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.trailingAnchor),
                    contentView.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor),
                    contentView.widthAnchor.constraint(equalTo: scrollView.frameLayoutGuide.widthAnchor),
                ])
            }
            
            setupMainInfoViewDymaically()
            SetupAdaptiveDetailsView()
        }
    }
    
    func SetupAdaptiveDetailsView()  {
        
        let titleView = UIView()
        titleView.backgroundColor = .whiteColor
        titleView.layer.cornerRadius = 5
        titleView.layer.maskedCorners = [.layerMinXMinYCorner, .layerMaxXMinYCorner]
        titleView.layer.shadowColor = UIColor.grayColor.cgColor
        titleView.layer.shadowOpacity = 0.5
        titleView.layer.shadowOffset = CGSize(width: 0, height: 2)
        titleView.layer.shadowRadius = 4
        titleView.translatesAutoresizingMaskIntoConstraints = false
        
        scrollView.addSubview(titleView)
        
        NSLayoutConstraint.activate([
            titleView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            titleView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            titleView.topAnchor.constraint(equalTo: contentView.topAnchor),
            titleView.heightAnchor.constraint(equalToConstant: 50)
        ])
        
        let titleLabel = UILabel()
        titleLabel.text = alertTitleString
        titleLabel.textColor = .appTextColor(defaultColor: .labelColor)
        titleLabel.font = UIFont.appFont(size: 18, weight: .bold)
        titleLabel.numberOfLines = 0
        titleLabel.textAlignment = .center
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        
        titleView.addSubview(titleLabel)
        
        NSLayoutConstraint.activate([
            titleLabel.leadingAnchor.constraint(equalTo: titleView.leadingAnchor, constant: 8),
            titleLabel.trailingAnchor.constraint(equalTo: titleView.trailingAnchor, constant: -8),
            titleLabel.centerXAnchor.constraint(equalTo: titleView.centerXAnchor),
            titleLabel.centerYAnchor.constraint(equalTo: titleView.centerYAnchor)
        ])
        
        titleView.addSubview(infoViewBackButton)
        
        NSLayoutConstraint.activate([
            infoViewBackButton.leadingAnchor.constraint(equalTo: titleView.leadingAnchor, constant: 16),
            infoViewBackButton.centerYAnchor.constraint(equalTo: titleView.centerYAnchor),
            infoViewBackButton.widthAnchor.constraint(equalToConstant: 40),
            infoViewBackButton.heightAnchor.constraint(equalToConstant: 40)
        ])
        
        let squareView = UIView()
        squareView.backgroundColor = .descriptionBGColor
        squareView.translatesAutoresizingMaskIntoConstraints = false
        squareView.layer.cornerRadius = 20
        squareView.layer.shadowColor = UIColor.grayColor.cgColor
        squareView.layer.shadowOpacity = 0.5
        squareView.layer.shadowOffset = CGSize(width: 0, height: 2)
        squareView.layer.shadowRadius = 4
        
        let descriptionTextLabel: UILabel = {
            let label = UILabel()
            label.font = UIFont.appFont(size: 17)
            label.textColor = .appTextColor(defaultColor: .labelColor)
            label.numberOfLines = 0
            label.textAlignment = .left
            label.semanticContentAttribute = .forceLeftToRight
            label.translatesAutoresizingMaskIntoConstraints = false
            return label
        }()
        
        func setupDescriptionTextLabel() {
            let cleanText = alertMessageString.trimmingCharacters(in: .whitespacesAndNewlines)
            let paragraphStyle = NSMutableParagraphStyle()
            paragraphStyle.alignment = .left
            paragraphStyle.lineBreakMode = .byWordWrapping
            paragraphStyle.baseWritingDirection = .leftToRight
            
            descriptionTextLabel.attributedText = NSAttributedString(
                string: cleanText,
                attributes: [
                    .font: UIFont.appFont(size: 17),
                    .foregroundColor: UIColor.appTextColor(defaultColor: .labelColor),
                    .paragraphStyle: paragraphStyle
                ]
            )
        }

        setupDescriptionTextLabel()
        squareView.addSubview(descriptionTextLabel)
       /// --------------
        let descriptionView: UIView = {
            let view = UIView()
            view.layer.cornerRadius = 20
            view.layer.shadowColor = UIColor.grayColor.cgColor
            view.layer.shadowOpacity = 0.5
            view.layer.shadowOffset = CGSize(width: 0, height: 2)
            view.layer.shadowRadius = 4
            view.backgroundColor = .suggestionBGColor
            view.translatesAutoresizingMaskIntoConstraints = false
            return view
        }()
        
        let descriptionLabel: UILabel = {
            let label = UILabel()
            label.text = alertrecommendationString
            label.font = UIFont.appFont(size: 15)
            label.textColor = .appTextColor(defaultColor: .labelColor)
            label.textAlignment = .left
            label.translatesAutoresizingMaskIntoConstraints = false
            label.numberOfLines = 0
            return label
        }()

        let starImageView: UIImageView = {
            let imageView = UIImageView()
            if #available(iOS 13.0, *) {
                imageView.image = UIImage(systemName: "star")
            } else {
                imageView.image = UIImage(named: "AppProtecttStarImage")
            }
            imageView.tintColor = .mainThemeColor
            imageView.contentMode = .scaleAspectFit
            imageView.translatesAutoresizingMaskIntoConstraints = false
            return imageView
        }()
        
        descriptionView.addSubview(descriptionLabel)
        descriptionView.addSubview(starImageView)
        
        NSLayoutConstraint.activate([
            starImageView.leadingAnchor.constraint(equalTo: descriptionView.leadingAnchor, constant: 12),
            starImageView.centerYAnchor.constraint(equalTo: descriptionView.centerYAnchor),
            starImageView.widthAnchor.constraint(equalToConstant: 22),
            starImageView.heightAnchor.constraint(equalToConstant: 22),
            
            descriptionLabel.leadingAnchor.constraint(equalTo: starImageView.trailingAnchor, constant: 10),
            descriptionLabel.trailingAnchor.constraint(equalTo: descriptionView.trailingAnchor, constant: -16),
            descriptionLabel.topAnchor.constraint(equalTo: descriptionView.topAnchor, constant: 12),
            descriptionLabel.bottomAnchor.constraint(equalTo: descriptionView.bottomAnchor, constant: -12)
        ])
        
        let labelSize = descriptionLabel.intrinsicContentSize
        let requiredHeight = labelSize.height + 16
        // Update the height constraint of the descriptionView
        descriptionView.constraints.forEach { constraint in
            if constraint.firstAttribute == .height {
                constraint.constant = requiredHeight
            }
        }
        
        NSLayoutConstraint.activate([
            // Main descriptive text (top card) only
            descriptionTextLabel.leadingAnchor.constraint(equalTo: squareView.leadingAnchor, constant: 16),
            descriptionTextLabel.trailingAnchor.constraint(equalTo: squareView.trailingAnchor, constant: -16),
            descriptionTextLabel.topAnchor.constraint(equalTo: squareView.topAnchor, constant: 16),
            descriptionTextLabel.bottomAnchor.constraint(equalTo: squareView.bottomAnchor, constant: -16)
        ])
        
        infoViewTableView.delegate = self
        infoViewTableView.dataSource = self
        infoViewTableView.register(AppTableViewCell.self, forCellReuseIdentifier: "AppCell")
        infoViewTableView.separatorStyle = .none
        infoViewTableView.tableHeaderView = UIView()
        
        infoViewTableView.backgroundColor = .themeLightBGColor
        infoViewTableView.layer.cornerRadius = 20
        infoViewTableView.layer.shadowColor = UIColor.black.cgColor
        infoViewTableView.layer.shadowOpacity = 0.5
        infoViewTableView.layer.shadowOffset = CGSize(width: 0, height: 2)
        infoViewTableView.layer.shadowRadius = 4
        infoViewTableView.translatesAutoresizingMaskIntoConstraints = false
        infoViewTableView.tableFooterView = UIView()
        
        let cellHeight = CGFloat(Int(installHarmFulAppNameList.count) * 30)
        infoViewTableView.reloadData()
        updateTableViewHeight()
       // infoViewTableView.heightAnchor.constraint(equalToConstant: cellHeight).isActive = true
        
        let acceptView: UIView = {
            let view = UIView()
            return view
        }()
        
        let acceptLabel: UILabel = {
            let label = UILabel()
            label.text = alertVerifycationMessageString
            label.font = UIFont.appFont(size: 16, weight: .bold)
            label.textColor = .appTextColor(defaultColor: .labelColor)
            label.textAlignment = .left
            label.numberOfLines = 0
            label.translatesAutoresizingMaskIntoConstraints = false
            return label
        }()
        
        acceptView.addSubview(acceptLabel)
        
        NSLayoutConstraint.activate([
            acceptLabel.centerXAnchor.constraint(equalTo: acceptView.centerXAnchor), // Centers horizontally
            acceptLabel.centerYAnchor.constraint(equalTo: acceptView.centerYAnchor), // Centers vertically
            acceptLabel.leadingAnchor.constraint(greaterThanOrEqualTo: acceptView.leadingAnchor, constant: 12),
            acceptLabel.trailingAnchor.constraint(lessThanOrEqualTo: acceptView.trailingAnchor, constant: -12),
            acceptLabel.topAnchor.constraint(equalTo: acceptView.topAnchor, constant: 4),
        ])

        
        acceptMessageView1.addSubview(acceptImageView1)
        
        NSLayoutConstraint.activate([
            acceptImageView1.leadingAnchor.constraint(equalTo: acceptMessageView1.leadingAnchor, constant: 10),
            acceptImageView1.centerYAnchor.constraint(equalTo: acceptMessageView1.centerYAnchor),
            acceptImageView1.widthAnchor.constraint(equalToConstant: 25),
            acceptImageView1.heightAnchor.constraint(equalToConstant: 25)
        ])
        
        let acceptMessageLabel1: UILabel = {
            let label = UILabel()
            label.text = ""
            label.text = alertYesMessageString
            label.font = UIFont.appFont(size: 16, weight: .medium)
            label.textColor = .appTextColor(defaultColor: .labelColor)
            label.textAlignment = .left
            label.numberOfLines = 0
            label.translatesAutoresizingMaskIntoConstraints = false
            return label
        }()
        
        acceptMessageView1.addSubview(acceptMessageLabel1)
        
        
        NSLayoutConstraint.activate([
            acceptMessageLabel1.leadingAnchor.constraint(equalTo: acceptImageView1.trailingAnchor, constant: 10),
            acceptMessageLabel1.trailingAnchor.constraint(equalTo: acceptMessageView1.trailingAnchor, constant: -10),
            acceptMessageLabel1.topAnchor.constraint(equalTo: acceptMessageView1.topAnchor, constant: 8),
            acceptMessageLabel1.bottomAnchor.constraint(equalTo: acceptMessageView1.bottomAnchor, constant: -8)
        ])
        
        acceptMessageView2.addSubview(acceptImageView2)
        
        NSLayoutConstraint.activate([
            acceptImageView2.leadingAnchor.constraint(equalTo: acceptMessageView2.leadingAnchor, constant: 10),
            acceptImageView2.centerYAnchor.constraint(equalTo: acceptMessageView2.centerYAnchor),
            acceptImageView2.widthAnchor.constraint(equalToConstant: 25),
            acceptImageView2.heightAnchor.constraint(equalToConstant: 25)
        ])
        
        let acceptMessageLabel2: UILabel = {
            let label = UILabel()
            label.text = ""
            label.text = alertNoMessageString
            label.font = UIFont.appFont(size: 16, weight: .medium)
            label.textColor = .appTextColor(defaultColor: .labelColor)
            label.textAlignment = .left
            label.numberOfLines = 0
            label.translatesAutoresizingMaskIntoConstraints = false
            return label
        }()
        
        acceptMessageView2.addSubview(acceptMessageLabel2)
        
        
        NSLayoutConstraint.activate([
            acceptMessageLabel2.leadingAnchor.constraint(equalTo: acceptImageView2.trailingAnchor, constant: 10),
            acceptMessageLabel2.trailingAnchor.constraint(equalTo: acceptMessageView2.trailingAnchor, constant: 10),
            acceptMessageLabel2.bottomAnchor.constraint(equalTo: acceptMessageView2.bottomAnchor, constant: 10),
            acceptMessageLabel2.centerYAnchor.constraint(equalTo: acceptMessageView2.centerYAnchor),
        ])
        
        NSLayoutConstraint.activate([
            infoViewCheckboxView.heightAnchor.constraint(equalToConstant: 50)
        ])
        
        infoViewCheckboxView.addSubview(infoViewCheckboxButton)
        
        NSLayoutConstraint.activate([
            infoViewCheckboxButton.leadingAnchor.constraint(equalTo: infoViewCheckboxView.leadingAnchor, constant: 20),
            infoViewCheckboxButton.topAnchor.constraint(equalTo: infoViewCheckboxView.topAnchor, constant: 10),
            infoViewCheckboxButton.widthAnchor.constraint(equalToConstant: 50),
            infoViewCheckboxButton.heightAnchor.constraint(equalToConstant: 30)
        ])
        infoViewCheckboxLabel.text = alertTimePeriodString
        infoViewCheckboxView.addSubview(infoViewCheckboxLabel)
        
        NSLayoutConstraint.activate([
            infoViewCheckboxLabel.leadingAnchor.constraint(equalTo: infoViewCheckboxButton.trailingAnchor, constant: 5),
            infoViewCheckboxLabel.trailingAnchor.constraint(equalTo: infoViewCheckboxView.trailingAnchor, constant: -10),
            infoViewCheckboxLabel.centerYAnchor.constraint(equalTo: infoViewCheckboxButton.centerYAnchor)
        ])
        
        
        infoViewCheckboxView.isHidden = true
        scrollView.addSubview(acceptMessageStackViewContainer)
        
        let spacer = UIView()
        NSLayoutConstraint.activate([
            spacer.heightAnchor.constraint(equalToConstant: 10)
        ])
        if alertadaptiveFlagString == "Y" {
            if harmfullRuleId.contains(alertRuleId){
                infoViewTableView.isHidden = false
                acceptMessageStackViewContainer.addArrangedSubview(squareView)
                acceptMessageStackViewContainer.addArrangedSubview(descriptionView)
                acceptMessageStackViewContainer.addArrangedSubview(infoViewTableView)
                acceptMessageStackViewContainer.addArrangedSubview(acceptView)
                acceptMessageStackViewContainer.addArrangedSubview(acceptMessageView1)
                acceptMessageStackViewContainer.addArrangedSubview(acceptMessageView2)
                acceptMessageStackViewContainer.addArrangedSubview(infoViewCheckboxView)
                acceptMessageStackViewContainer.addArrangedSubview(spacer)
            }
            else{
                infoViewTableView.isHidden = true
                acceptMessageStackViewContainer.addArrangedSubview(squareView)
                acceptMessageStackViewContainer.addArrangedSubview(descriptionView)
                acceptMessageStackViewContainer.addArrangedSubview(acceptView)
                acceptMessageStackViewContainer.addArrangedSubview(acceptMessageView1)
                acceptMessageStackViewContainer.addArrangedSubview(acceptMessageView2)
                acceptMessageStackViewContainer.addArrangedSubview(infoViewCheckboxView)
                acceptMessageStackViewContainer.addArrangedSubview(spacer)
            }
        }else {
            if harmfullRuleId.contains(alertRuleId){
                acceptMessageStackViewContainer.addArrangedSubview(squareView)
                acceptMessageStackViewContainer.addArrangedSubview(descriptionView)
                acceptMessageStackViewContainer.addArrangedSubview(infoViewTableView)
                acceptMessageStackViewContainer.addArrangedSubview(spacer)
            }
            else {
                acceptMessageStackViewContainer.addArrangedSubview(squareView)
                acceptMessageStackViewContainer.addArrangedSubview(descriptionView)
                acceptMessageStackViewContainer.addArrangedSubview(spacer)
            }
            
        }

        bottomActionBackgroundView.isHidden = false
        if bottomActionBackgroundView.superview == nil {
            view.addSubview(bottomActionBackgroundView)
            NSLayoutConstraint.activate([
                bottomActionBackgroundView.leadingAnchor.constraint(equalTo: dimmedView.leadingAnchor),
                bottomActionBackgroundView.trailingAnchor.constraint(equalTo: dimmedView.trailingAnchor),
                bottomActionBackgroundView.bottomAnchor.constraint(equalTo: dimmedView.bottomAnchor),
                bottomActionBackgroundView.heightAnchor.constraint(equalToConstant: 80)
            ])
        }
        
        
        if alertadaptiveFlagString == "N"{
            
            if alertActionString == "Warning"{
                // Remove infoViewSkipButton if it exists
                if infoViewSkipButton.superview != nil {
                    // Remove infoViewSkipButton if it exists as a subview
                    infoViewSkipButton.removeFromSuperview()
                }

                    // Add contentButtonStackView
                    bottomActionBackgroundView.addSubview(contentButtonStackView)
                    
                    // Activate constraints for contentButtonStackView
                    NSLayoutConstraint.activate([
                        
                        contentButtonStackView.leadingAnchor.constraint(equalTo: bottomActionBackgroundView.leadingAnchor, constant: 16),
                        contentButtonStackView.trailingAnchor.constraint(equalTo: bottomActionBackgroundView.trailingAnchor, constant: -16),
                        contentButtonStackView.bottomAnchor.constraint(equalTo: bottomActionBackgroundView.bottomAnchor, constant: -15),
                        contentButtonStackView.heightAnchor.constraint(equalToConstant: 56)
                    ])
            }
            else{
                if contentButtonStackView.superview != nil {
                    contentButtonStackView.removeFromSuperview()
                }
                    // Add infoViewSkipButton again
                    bottomActionBackgroundView.addSubview(infoViewSkipButton)
                    
                    // Activate constraints for infoViewSkipButton
                    NSLayoutConstraint.activate([
                        infoViewSkipButton.leadingAnchor.constraint(equalTo: bottomActionBackgroundView.leadingAnchor, constant: 16),
                        infoViewSkipButton.trailingAnchor.constraint(equalTo: bottomActionBackgroundView.trailingAnchor, constant: -16),
                        infoViewSkipButton.bottomAnchor.constraint(equalTo: bottomActionBackgroundView.bottomAnchor, constant: -15),
                        infoViewSkipButton.heightAnchor.constraint(equalToConstant: 56)
                    ])
            }
          
        }
        else{
            
            if contentButtonStackView.superview != nil {
                contentButtonStackView.removeFromSuperview()
            }
                // Add infoViewSkipButton again
                bottomActionBackgroundView.addSubview(infoViewSkipButton)
                
                // Activate constraints for infoViewSkipButton
                NSLayoutConstraint.activate([
                    infoViewSkipButton.leadingAnchor.constraint(equalTo: bottomActionBackgroundView.leadingAnchor, constant: 16),
                    infoViewSkipButton.trailingAnchor.constraint(equalTo: bottomActionBackgroundView.trailingAnchor, constant: -16),
                    infoViewSkipButton.bottomAnchor.constraint(equalTo: bottomActionBackgroundView.bottomAnchor, constant: -15),
                    infoViewSkipButton.heightAnchor.constraint(equalToConstant: 56)
                ])
        }
        
        NSLayoutConstraint.activate([
            acceptMessageStackViewContainer.topAnchor.constraint(equalTo: titleView.bottomAnchor, constant: 10),
            acceptMessageStackViewContainer.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor , constant: 16),
            acceptMessageStackViewContainer.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor , constant: -16),
            acceptMessageStackViewContainer.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor, constant: -80),
            
        ])
    }
    
    func addSubviewIfNeeded(parentView: UIView, subview: UIView) {
        if subview.superview == nil {
            parentView.addSubview(subview)
        }
    }
    
    class NonSelectableTextView: UITextView {
        override var canBecomeFirstResponder: Bool {
            return false // Disable selection
        }

        override func canPerformAction(_ action: Selector, withSender sender: Any?) -> Bool {
            return false // Disable copy, paste, etc.
        }
    }
}

// MARK: - All Functions
extension AppProtecttBottomViewController {
    
    private func getAllScannedListValue()  {
        
        if isCloseAction == true {
            let scanlist = AppProtecttHandler.getAllScannedVulListValue()
            let filteredList = scanlist.filter {
                ($0["ruleaction"] as? String == "Close") // replace "someRuleId" with your target value
            }
            allScannedList = filteredList
        } else {
            allScannedList = AppProtecttHandler.getAllScannedVulListValue()
        }
        for (index, data) in allScannedList.enumerated() {
           
            if let action = data["ruleaction"], action as? String == "Block" {
                selectedRowIndex = index
                showBlockView(selectedIndex: selectedRowIndex ?? 0)
                isBlockView = true
            }
            if let action = data["ruleaction"], action as? String == "Close" {
                selectedRowIndex = index
                showBlockView(selectedIndex: selectedRowIndex ?? 0)
                isBlockView = true
            }
        }
        if !isBlockView {
            isBlockView = false
            updateIssuesUISetup()
        }
    }
    
    private func updateIssuesUISetup() {
        if allScannedList.count == 1{
            warnalertFlag = true
            infoViewBackButton.isHidden = true
            mainAlertView.isHidden = true
            containerView.isHidden = true
            self.scrollView.isHidden = false
            self.dimmedView.isHidden = false
            self.infoViewSkipButton.isHidden = false
            selectedRowIndex = 0
            infoViewInitialSetUp(selectedIndex: 0)
            
            return
        }else if allScannedList.count == 0 {
            resetAll()
            return
        }else {
            if !isInfoView {
                self.warnalertFlag = false
                self.mainAlertView.isHidden = false
                self.containerView.isHidden = false
                self.scrollView.isHidden = true
                self.dimmedView.isHidden = true
                self.bottomActionBackgroundView.isHidden = true
                self.overAllSkipVulnerabilityButton.isHidden = false
                self.infoViewSkipButton.isHidden = true
                contentButtonStackView.isHidden = true
                let issuesCount = allScannedList.count
                let issuesText = issuesCount == 1 ? "Issue detected on your device!" : "\(issuesCount) Issues detected on your device!"
                secIssuesLabel.text = issuesText
                overAllVulnerabilityTableView.reloadData()
                let initialPopupViewHeight = calculateInitialPopupViewHeight()
                popupViewHeightConstraint?.isActive = false
                
                if allScannedList.count > 2 {
                    
                    popupViewHeightConstraint = mainAlertView.heightAnchor.constraint(equalToConstant: initialPopupViewHeight)
                } else {
                    
                    popupViewHeightConstraint = mainAlertView.heightAnchor.constraint(equalToConstant: 484)
                }
                popupViewHeightConstraint.isActive = true
                view.layoutIfNeeded()
            }else {
                if isScreenMirroringDetected {
                    let hasScreenMirroringDetected = allScannedList.contains { dict in
                        guard let ruleId = dict["ruleId"] as? Int else { return false }
                        return ruleId == 62
                    }
                    if !hasScreenMirroringDetected {
                        isScreenMirroringDetected = false
                        self.warnalertFlag = false
                        self.mainAlertView.isHidden = false
                        self.containerView.isHidden = false
                        self.scrollView.isHidden = true
                        self.dimmedView.isHidden = true
                        self.bottomActionBackgroundView.isHidden = true
                        self.overAllSkipVulnerabilityButton.isHidden = false
                        self.infoViewSkipButton.isHidden = true
                        contentButtonStackView.isHidden = true
                        let issuesCount = allScannedList.count
                        let issuesText = issuesCount == 1 ? "Issue detected on your device!" : "\(issuesCount) Issues detected on your device!"
                        secIssuesLabel.text = issuesText
                        overAllVulnerabilityTableView.reloadData()
                        let initialPopupViewHeight = calculateInitialPopupViewHeight()
                        popupViewHeightConstraint?.isActive = false
                        
                        if allScannedList.count > 2 {
                            
                            popupViewHeightConstraint = mainAlertView.heightAnchor.constraint(equalToConstant: initialPopupViewHeight)
                        } else {
                            
                            popupViewHeightConstraint = mainAlertView.heightAnchor.constraint(equalToConstant: 484)
                        }
                        popupViewHeightConstraint.isActive = true
                        view.layoutIfNeeded()
                    }
                }
            }
        }
    }

    @objc func didActive(){
        backgroundValidation()
        DispatchQueue.main.asyncAfter(deadline: .now() + 7.0){
            self.reScanScreenMiroring()
        }
    }
    func backgroundValidation() {
        isBlockView = false
        getAllScannedListValue()
    }
    func reScanScreenMiroring()  {
        let newallScannedList = AppProtecttHandler.getAllScannedVulListValue()
        for (_, data) in newallScannedList.enumerated() {
            if let action = data["ruleid"], action as? Int == 62 {
                if !isScreenMirroringDetected {
                    isInfoView = false
                    isScreenMirroringDetected = true
                    allScannedList = AppProtecttHandler.getAllScannedVulListValue()
                    for (index, data) in allScannedList.enumerated() {
                        if let action = data["ruleaction"], action as? String == "Block" {
                            selectedRowIndex = index
                            showBlockView(selectedIndex: selectedRowIndex ?? 0)
                            isBlockView = true
                        }
                        if let action = data["ruleaction"], action as? String == "Close" {
                            selectedRowIndex = index
                            showBlockView(selectedIndex: selectedRowIndex ?? 0)
                            isBlockView = true
                        }
                    }
                    if !isBlockView {
                        isBlockView = false
                        updateIssuesUISetup()
                    }
                }
            }
        }
    }
    func showBlockView(selectedIndex: Int) {
        
        if !iscloseAlertShown{
            warnalertFlag = true
            infoViewBackButton.isHidden = true
            self.mainAlertView.isHidden = true
            self.containerView.isHidden = true
            self.infoViewInitialSetUp(selectedIndex: selectedIndex)
        }
        return
            
    }
    
    func setupMainInfoViewDymaically()  {
        //alertRuleId
        switch alertRuleId{
        case 2008:
            allHarmAppsList = AppProtecttHandler.getBlockHarmAppsList()
            adaptiveConfigValue = AppProtecttHandler.getHarmAppsConfigValueBlock()
        case 2009:
            allHarmAppsList = AppProtecttHandler.getWarningHarmAppsList()
            adaptiveConfigValue = AppProtecttHandler.getHarmAppsConfigValueWarning()
        default:
            allHarmAppsList = AppProtecttHandler.getHarmAppsList()
            adaptiveConfigValue = AppProtecttHandler.getHarmAppsConfigValue()
        }
                
        if allHarmAppsList.count != 0 {
            
            installHarmFulAppNameList = allHarmAppsList.compactMap { dictionary in
                return (dictionary["addPar1"] as? String , dictionary["addPar2"] as? String) as? (String, String)
            }
        }
    }
    
    
    func calculateInitialPopupViewHeight() -> CGFloat {
        let screenHeight = UIScreen.main.bounds.height
        let initialHeight: CGFloat
        
        // For the "multiple issues" popup we want less vertical whitespace.
        // (The table uses available space; when popup is too tall, footer doesn't pin to the button and looks separated.)
        let issuesCount = allScannedList.count
        if issuesCount >= 3 {
            initialHeight = screenHeight <= 700 ? 470 : 510
        } else {
            initialHeight = screenHeight <= 700 ? 540 : 570
        }
        
        return initialHeight
    }
    func calculateScrollViewHeight() -> CGFloat{
        
        let screenHeight = UIScreen.main.bounds.height
        let screenWidth = UIScreen.main.bounds.width
        let isIPad = UIDevice.current.userInterfaceIdiom == .pad
        
        var initialHeight: CGFloat
        
        if isIPad {
            initialHeight = 0.6 // Adjust as needed
        } else {
            
            if screenHeight <= 568 { // iPhone SE size or smaller
                initialHeight = 0.9
            } else if screenHeight <= 667 { // iPhone 6/7/8 size
                initialHeight = 0.9
            } else if screenHeight <= 812 { // iPhone X/XS/11 Pro size
                initialHeight = 0.7
            } else if screenHeight <= 896 { // iPhone XR/11 size
                initialHeight = 0.7
            } else if screenWidth == 414 && screenHeight == 896 { // iPhone 11 Pro Max size
                initialHeight = 0.7
            } else {
                initialHeight = 0.7
            }
        }
        
        return initialHeight
    }

    private func replaceScrollViewHeightConstraint(constant: CGFloat) {
        scrollViewHeightConstraint.isActive = false
        scrollViewHeightConstraint = scrollView.heightAnchor.constraint(equalToConstant: constant)
        scrollViewHeightConstraint.isActive = true
    }
    
    func calculateInitialScrollViewHeights() -> CGFloat{
        return UIScreen.main.bounds.height * 0.5
    }
    
    func startCountdownTimer() {
        if isCountdownTimerRunning{
            return
        }
        isCountdownTimerRunning = true
        countdownTimer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { [weak self] timer in
            guard let self = self else {
                timer.invalidate()
                return
            }
            
            if self.countdownTime > 0 {
                DispatchQueue.main.async {
                    self.infoViewSkipButton.setTitle("Close App(\(self.countdownTime))", for: .normal)
                    self.countdownTime -= 1
                }
                
            } else {
                DispatchQueue.main.async {
                    self.infoViewSkipButton.setTitle("Close App", for: .normal)
                    self.infoViewSkipButton.isHidden = false
                    self.contentButtonStackView.isHidden = false
                    self.infoViewCheckboxView.isHidden = true
                    self.infoViewBackButton.isHidden = true
                }
               
                timer.invalidate() // Stop the timer
            }
        }
    }
}

// MARK: - All Button Actions

extension AppProtecttBottomViewController {
    
    @objc func overAllSkipVulnerabilityButtonTapped(_ sender: UIButton) {
        
        var skippedVulnerabilities = [String]()
        
        for value in allScannedList{
            let selectedruleid = value["ruleid"] as? Int ?? 0
            skippedVulnerabilities.append(String(selectedruleid))
        }
        
        allScannedList.removeAll()
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5){
            AppProtecttHandler.skipAllertarray(ruleId: skippedVulnerabilities, isHarmAppSkip: false, permissionStatus: "S", isLocationPermission: false)
            
        }
        
        if let topViewController = AppProtecttHandler.getTopViewController(), topViewController is AppProtecttBottomViewController {
            topViewController.dismiss(animated: false, completion: {
             /*   //AXISODC-60143 AppProtect.ai START
                self.bridgeReloadShortCut()
                //AXISODC-60143 AppProtect.ai END */
            })
        }
    }
    
   /* //AXISODC-60143 AppProtect.ai START
    func bridgeReloadShortCut() {

        let sharedManager = MobeixNativeComBridgeClass.sharedManager()

        let isShortcut = sharedManager.getSessionsData("fromDynamicShortcut") as? String ?? ""

        if (isShortcut == "YES") {
            let shortcutData = sharedManager.getSessionsData("fromDynamicShortcutData")
            print("isShortcut : \(isShortcut),\nShortcutData : \(shortcutData)")

            let appDelegate: MobeixLibAppDelegate? = UIApplication.shared.delegate as? MobeixLibAppDelegate
            appDelegate?.openDeepLinkUrl(forService: (shortcutData as! String))
            sharedManager.deleteSessionData("fromDynamicShortcut")
            sharedManager.deleteSessionData("fromDynamicShortcutData")
        }
        //AppProtecttBottomViewController - infoviewSkipButtonTapped
    }
    //AXISODC-60143 AppProtect.ai END */
    
    @objc func infoviewSkipButtonTapped() {
        isInfoView = false
        if infoViewSkipButton.currentTitle == "Proceed" {
            guard let rowIndex = selectedRowIndex else {
                return
            }
            
            skippedItems.append(allScannedList[rowIndex])
            
            let selectedData = allScannedList[rowIndex]
            let selectedruleid = selectedData["ruleid"] as? Int ?? 0
            
            allScannedList.remove(at: rowIndex)
            scrollView.subviews.forEach { $0.removeFromSuperview() }
            
            if allScannedList.isEmpty {
                //self.dismiss(animated: false, completion: nil)
                if let topViewController = AppProtecttHandler.getTopViewController(), topViewController is AppProtecttBottomViewController {
                    topViewController.dismiss(animated: false, completion: {
                       /* //AXISODC-60143 AppProtect.ai START
                        self.bridgeReloadShortCut()
                        //AXISODC-60143 AppProtect.ai END */
                    })
                }
            }
            else {
                scrollView.isHidden = true
                dimmedView.isHidden = true
                bottomActionBackgroundView.isHidden = true
                containerView.isHidden = true
                infoViewSkipButton.isHidden = true
                contentButtonStackView.isHidden = true
                UIView.animate(withDuration: 0.3) {
                    self.mainAlertView.isHidden = false
                    self.containerView.isHidden = false
                    self.view.layoutIfNeeded()
                }
                scrollView.subviews.forEach({ $0.removeFromSuperview() })
                acceptMessageView1.subviews.forEach({ $0.removeFromSuperview() })
                acceptMessageView2.subviews.forEach({ $0.removeFromSuperview() })
                updateIssuesUISetup()
            }
            if isAccepted {
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.5){
                    AppProtecttHandler.skipAlert(ruleId: selectedruleid, isHarmAppSkip: true, permissionStatus: "S", isLocationPermission: false, adaptiveAccept: self.isAccepted)
                        //.skipAlert(ruleId: selectedruleid, isHarmAppSkip: true)
                    self.isAccepted = false
                    self.updateIssuesUISetup()
                }
            }else {
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.5){
                    AppProtecttHandler.skipAlert(ruleId: selectedruleid, isHarmAppSkip: false, permissionStatus: "S", isLocationPermission: false, adaptiveAccept: self.isAccepted)                        //.skipAllert(ruleId: selectedruleid, isHarmAppSkip: false)
                    self.updateIssuesUISetup()
                }
            }
            
           // isAccepted = false
            infoViewCheckboxButton.isSelected = false
        } else if infoViewSkipButton.currentTitle == "Close App" {
//            fatalError()
            exit(0)
        }
    }
    
    @objc func overAllCheckBoxAcceptButtonTap(_ sender: UIButton) {
        sender.isSelected = !sender.isSelected
        
        for subview in sender.superview?.subviews ?? [] {
            if let skipButton = subview as? UIButton, skipButton.title(for: .normal) == "Proceed" {
                skipButton.isHidden = !sender.isSelected
                
                let backgroundViewHeight: CGFloat = sender.isSelected ? 120 : 70
                bottomCheckoxBackgroundView.constraints.forEach { constraint in
                    if constraint.firstAttribute == .height {
                        constraint.constant = backgroundViewHeight
                    }
                }
                
                UIView.animate(withDuration: 0.3) {
                    self.view.layoutIfNeeded()
                }
            }
        }
    }
    
    @objc func infoViewCheckboxButtonTapped(_ sender: UIButton) {
        sender.isSelected = !sender.isSelected
        isAccepted = sender.isSelected
    }
    
    @objc func infoViewBackButtonTapped() {
        scrollView.subviews.forEach({ $0.removeFromSuperview() })
        acceptMessageView1.subviews.forEach({ $0.removeFromSuperview() })
        acceptMessageView2.subviews.forEach({ $0.removeFromSuperview() })
        isInfoView = false
        scrollView.isHidden = true
        dimmedView.isHidden = true
        bottomActionBackgroundView.isHidden = true
        infoViewSkipButton.isHidden = true
        contentButtonStackView.isHidden = true
        isAccepted = false
        infoViewCheckboxButton.isSelected = false
        UIView.animate(withDuration: 0.3) {
            self.mainAlertView.isHidden = false
            self.containerView.isHidden = false
        }
    }
    
    @objc private func yesImageViewTapped() {
        isYesSelected = true
        infoViewSkipButton.isHidden = false
        contentButtonStackView.isHidden = false
        updateImageViewSelectionState()
        infoViewCheckboxView.isHidden = true
        self.isAccepted = false
        infoViewCheckboxButton.isSelected = false
    }
    
    @objc private func noImageViewTapped() {
        isYesSelected = false
        infoViewSkipButton.isHidden = false
        contentButtonStackView.isHidden = false
        updateImageViewSelectionState()
        infoViewCheckboxView.isHidden = false
        let yOffSet = 70
        DispatchQueue.main.async {
            UIView.animate(withDuration: 0.2, delay: 0, options: UIView.AnimationOptions.curveLinear, animations: {
                self.scrollView.contentOffset.y = CGFloat(yOffSet)
            }, completion: nil)
        }
    }
    
    private func updateImageViewSelectionState() {
        
        acceptImageView1.image = isYesSelected ? UIImage(named: "AppProtecttselect") : UIImage(named: "AppProtecttunselect")
        acceptImageView2.image = isYesSelected ? UIImage(named: "AppProtecttunselect") : UIImage(named: "AppProtecttselect")
        infoViewSkipButton.setTitle(isYesSelected ? "Close App" : "Proceed", for: .normal)
        
    }
}

// MARK: - TableView Delegate and DataSource

extension AppProtecttBottomViewController :  UITableViewDataSource, UITableViewDelegate {
    
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if tableView == self.overAllVulnerabilityTableView{
            return allScannedList.count
        }else {
            return installHarmFulAppNameList.count
        }
    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if tableView == self.overAllVulnerabilityTableView{
            return 55 //height for cllective error
        }else {
            return 30
        }
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        if tableView == self.overAllVulnerabilityTableView {
            let cell = tableView.dequeueReusableCell(withIdentifier: "Cell", for: indexPath)
            cell.contentView.subviews.forEach { $0.removeFromSuperview() }
            
            let allDataValue = allScannedList[indexPath.row]
            cell.backgroundColor = .whiteColor
            cell.textLabel?.textColor = .appTextColor(defaultColor: .labelColor)
            cell.layer.masksToBounds = true
            cell.selectionStyle = .none
            
            let titleLabel = UILabel()
            titleLabel.text = allDataValue["title"] as? String
            titleLabel.font = UIFont.appFont(size: 16, weight: .bold)
            titleLabel.textColor = .appTextColor(defaultColor: .labelColor)
            titleLabel.translatesAutoresizingMaskIntoConstraints = false
            titleLabel.numberOfLines = 1
            titleLabel.setContentHuggingPriority(.defaultHigh, for: .horizontal)
            titleLabel.setContentCompressionResistancePriority(.defaultLow, for: .horizontal)
            cell.contentView.addSubview(titleLabel)
            
            let infoImageView: UIImageView = {
                let imageView = UIImageView()
                if #available(iOS 13.0, *) {
                    imageView.image = UIImage(systemName: "exclamationmark.triangle")
                }
                imageView.tintColor = .mainThemeColor
                imageView.contentMode = .scaleAspectFit
                imageView.translatesAutoresizingMaskIntoConstraints = false
                return imageView
            }()
            cell.contentView.addSubview(infoImageView)
            
            let fixIssueButton: UIButton = {
                let button = UIButton(type: .system)
                button.setTitle("Fix Issue", for: .normal)
                button.setTitleColor(.mainThemeColor, for: .normal)
                button.layer.cornerRadius = 0
                button.layer.borderWidth = 0
                button.layer.borderColor = UIColor.mainThemeColor.cgColor
                button.backgroundColor = .whiteColor
                button.titleLabel?.font = UIFont.appFont(size: 14, weight: .bold)
                button.contentEdgeInsets = UIEdgeInsets(top: 0, left: 10, bottom: 0, right: 10) // Add 5 points of padding
                button.sizeToFit()
                button.isHidden = true
                return button
            }()
            
            let separatorView: UIView = {
                let view = UIView()
                view.backgroundColor = UIColor(
                    red: 226,
                    green: 226,
                    blue: 226,
                    alpha: 1
                )
                view.translatesAutoresizingMaskIntoConstraints = false
                return view
            }()
            cell.contentView.addSubview(separatorView)
            
            let customContentView = UIView()
            customContentView.backgroundColor = .clear
            customContentView.translatesAutoresizingMaskIntoConstraints = false
            
            cell.contentView.addSubview(customContentView)
            cell.contentView.sendSubviewToBack(customContentView)
            
            NSLayoutConstraint.activate([
                customContentView.leadingAnchor.constraint(equalTo: cell.contentView.leadingAnchor, constant: 0),
                customContentView.trailingAnchor.constraint(equalTo: cell.contentView.trailingAnchor, constant: -10),
                // Reduce vertical padding inside the row.
                customContentView.topAnchor.constraint(equalTo: cell.contentView.topAnchor, constant: 2),
                customContentView.bottomAnchor.constraint(equalTo: cell.contentView.bottomAnchor, constant: -2)
                
                
                
                
            ])
            let button = UIButton()
            if #available(iOS 13.0, *) {
                button.setImage(UIImage(systemName: "info.circle"), for: .normal)
            } else {
                // Fallback on earlier versions
            }
            button.tintColor = .grayColor
            button.addTarget(self, action: #selector(infoButtonTapped(_:)), for: .touchUpInside)
            button.translatesAutoresizingMaskIntoConstraints = false
            customContentView.addSubview(button)
            NSLayoutConstraint.activate(
                [
                    titleLabel.topAnchor.constraint(equalTo: customContentView.topAnchor, constant: 0),
                    titleLabel.leadingAnchor
                        .constraint(
                            equalTo: infoImageView.trailingAnchor,
                            constant: 12
                        ),
                    infoImageView.centerYAnchor
                        .constraint(
                            equalTo: titleLabel.centerYAnchor,
                            constant: 0
                        ),
                    infoImageView.leadingAnchor.constraint(equalTo: customContentView.leadingAnchor, constant: 16),
                    infoImageView.widthAnchor.constraint(equalToConstant: 22),
                    infoImageView.heightAnchor.constraint(equalToConstant: 22)

                ]
            )
          
            NSLayoutConstraint.activate([
                button.centerYAnchor.constraint(equalTo: titleLabel.centerYAnchor, constant: 2),
                button.leadingAnchor.constraint(equalTo: titleLabel.trailingAnchor, constant: 5),
                button.trailingAnchor.constraint(lessThanOrEqualTo: customContentView.trailingAnchor, constant: -5),
                button.widthAnchor.constraint(equalToConstant: 24),
                button.heightAnchor.constraint(equalToConstant: 24)
            ])
            
            fixIssueButton.translatesAutoresizingMaskIntoConstraints = false
            customContentView.addSubview(fixIssueButton)
            NSLayoutConstraint
                .activate(
                    [
                        fixIssueButton.topAnchor.constraint(
                            equalTo: titleLabel.bottomAnchor,
                            constant: 3
                        ),
                        fixIssueButton.leadingAnchor.constraint(equalTo: customContentView.leadingAnchor, constant: 16),
                        fixIssueButton.heightAnchor.constraint(equalToConstant: 0),
                        fixIssueButton.bottomAnchor
                            .constraint(
                                equalTo: customContentView.bottomAnchor,
                                constant: 0
                            ),
                        
                        separatorView.bottomAnchor.constraint(equalTo: customContentView.bottomAnchor),
                        separatorView.leadingAnchor.constraint(equalTo: customContentView.leadingAnchor, constant: 20),
                        separatorView.trailingAnchor.constraint(equalTo: customContentView.trailingAnchor, constant: -20),
                        separatorView.heightAnchor.constraint(equalToConstant: 1)
                        
                    ]
                )
            return cell
        }
        else {
            
            guard let cell = tableView.dequeueReusableCell(withIdentifier: "AppCell", for: indexPath) as? AppTableViewCell else {
                fatalError("Failed to dequeue AppTableViewCell")
            }


            // Check if indexPath.row is within valid range
            if indexPath.row < installHarmFulAppNameList.count {
                let (_, name) = installHarmFulAppNameList[indexPath.row]
                cell.backgroundColor = .clear
                cell.appNameLabel.text = name
                cell.selectionStyle = .none
                cell.appNameLabel.textColor = .appTextColor(defaultColor: .labelColor)
            } else {
                print("Error: indexPath.row (\(indexPath.row)) is out of range")
            }
            
            return cell
        }
    }
    
    //checkbox component
    func tableView(_ tableView: UITableView, viewForFooterInSection section: Int) -> UIView? {
               if tableView == overAllVulnerabilityTableView {
            
            if tableView.tableFooterView != RiskCheckboxFooter() {
         
                let footerView = RiskCheckboxFooter(frame: CGRect(x: 0, y: 0, width: tableView.bounds.width, height: 40)) // risk
                footerView.setSelectedColor(.mainThemeColor)
                footerView.checkboxButton
                    .addTarget(
                        self,
                        action: #selector(checkboxTapped),
                        for: .touchUpInside
                    )
                
                footerView.checkboxButton.isSelected = isRiskAccepted
                overAllSkipVulnerabilityButton.isEnabled = footerView.checkboxButton.isSelected
                overAllSkipVulnerabilityButton.backgroundColor = overAllSkipVulnerabilityButton.isEnabled
                ? .mainThemeColor
                : UIColor.whiteColor // Disabled state color
                
                return footerView
            }
         
        }else{
            return UIView()
        }
        return UIView()
    }
    
    @objc func checkboxTapped(_ button: UIButton) {
        button.isSelected.toggle()
        isRiskAccepted.toggle()
        overAllSkipVulnerabilityButton.isEnabled = button.isSelected
        overAllSkipVulnerabilityButton.backgroundColor = .whiteColor //.white
        overAllSkipVulnerabilityButton.layer.cornerRadius = 8
        overAllSkipVulnerabilityButton.layer.borderColor = UIColor.mainThemeColor.cgColor
        overAllSkipVulnerabilityButton.layer.masksToBounds = true
    }

    func tableView(_ tableView: UITableView, heightForFooterInSection section: Int) -> CGFloat {
        if tableView == overAllVulnerabilityTableView {
            // Match `viewForFooterInSection` frame height so we don't get extra blank space.
            return 40
        }else {
            return .leastNonzeroMagnitude
        }
    }
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        .leastNonzeroMagnitude
    }
    
    @objc func infoButtonTapped(_ sender: UIButton) {
        isInfoView = true
        isMainAlertViewDisplayed = false
        mainAlertView.isHidden = true
        containerView.isHidden = true
        let point = sender.convert(CGPoint.zero, to: self.overAllVulnerabilityTableView)
        if let indexPath = self.overAllVulnerabilityTableView.indexPathForRow(at: point) {
            selectedRowIndex = indexPath.row
        }
        
        var superView = sender.superview
        while superView != nil && !(superView is UITableViewCell) {
            superView = superView?.superview
        }
        
        guard let cell = superView as? UITableViewCell,
              let indexPath = overAllVulnerabilityTableView.indexPath(for: cell) else {
            return
        }
        
        DispatchQueue.main.async {
            self.infoViewInitialSetUp(selectedIndex: self.selectedRowIndex ?? 0)
        }

    }
}

class AppTableViewCell: UITableViewCell {
    let appNameLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.latoRegular(size: 12)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    let installationStatusImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        
        addSubview(installationStatusImageView)
        addSubview(appNameLabel)
        
        NSLayoutConstraint.activate([
            appNameLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 20),
            appNameLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -20),
            appNameLabel.centerYAnchor.constraint(equalTo: centerYAnchor),
            
            installationStatusImageView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -20),
            installationStatusImageView.centerYAnchor.constraint(equalTo: centerYAnchor),
            installationStatusImageView.widthAnchor.constraint(equalToConstant: 10),
            installationStatusImageView.heightAnchor.constraint(equalToConstant: 10)
        ])
    }
    
    required init?(coder: NSCoder) {
        fatalError("(coder:) has not been implemented")
    }
    
}

//checkbox component
class RiskCheckboxFooter: UIView {
    
    let checkboxButton: UIButton = {
        let button = UIButton(type: .system)
        button.tintColor = .clear
        let bottonColor = button.isSelected ? UIColor.mainThemeColor : UIColor.grayColor
        
        if #available(iOS 13.0, *) {
            button.setImage(
                UIImage(systemName: "square")?
                    .withTintColor(bottonColor, renderingMode: .alwaysOriginal),
                for: .normal)
            button.setImage(
                UIImage(systemName: "checkmark.square.fill")?
                    .withTintColor(bottonColor, renderingMode: .alwaysOriginal),
                for: .selected)
        } else {
            if #available(iOS 13.0, *) {
                button.setImage(
                    UIImage(named: "Unchecked")?.withTintColor(bottonColor, renderingMode: .alwaysOriginal),
                    for: .normal)
            } else {
                // Fallback on earlier versions
            }
            if #available(iOS 13.0, *) {
                button.setImage(
                    UIImage(named: "checked")?.withTintColor(bottonColor, renderingMode: .alwaysOriginal),
                    for: .selected)
            } else {
                // Fallback on earlier versions
            }
        }
        button.isSelected = false
        return button
    }()
    
    
    func setSelectedColor(_ color: UIColor) {
        if #available(iOS 13.0, *) {
            checkboxButton.setImage(
                UIImage(systemName: "checkmark.square.fill")?
                    .withTintColor(color, renderingMode: .alwaysOriginal),
                for: .selected
            )
        }else {
            checkboxButton.setImage(
                UIImage(named: "checked")?.withRenderingMode(.alwaysOriginal),//warning
                for: .selected)
        }
    }
    
    
    private let label: UILabel = {
        let label = UILabel()
        label.text = "I accept the risk. I wish to skip all alerts for now"
        label.numberOfLines = 0
        label.textColor = .appTextColor(defaultColor: .labelColor)
        label.font = UIFont.appFont(size: 14)
        return label
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        setupUI()
     
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    //ui for checkbox and
    private func setupUI() {
        addSubview(checkboxButton)
        addSubview(label)
        self.backgroundColor = .whiteColor
        // Prevent the label from drawing outside the footer height.
        self.clipsToBounds = true
        
      
        checkboxButton.translatesAutoresizingMaskIntoConstraints = false
        label.translatesAutoresizingMaskIntoConstraints = false
        
        
        NSLayoutConstraint.activate([
            // Positioning the checkboxButton
            checkboxButton.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            checkboxButton.centerYAnchor.constraint(equalTo: centerYAnchor),
            checkboxButton.heightAnchor.constraint(equalToConstant: 30),
            checkboxButton.widthAnchor.constraint(equalToConstant: 30),
            
            // Positioning the label
            label.leadingAnchor.constraint(equalTo: checkboxButton.trailingAnchor, constant: 2),
            label.centerYAnchor.constraint(equalTo: centerYAnchor),
            label.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -14)
        ])

    }
    
}

@available(iOS 11.0, *)
extension AppProtecttBottomViewController: UIScrollViewDelegate {
    // Add any additional scroll view delegate methods if needed
}

extension UIColor {
    
    static var mainThemeColor: UIColor {
        return AppProtecttBottomViewController.customPrimaryColor ?? UIColor(hex: "#AE0F13")
    }
    
    static var themeLightBGColor: UIColor {
        return AppProtecttBottomViewController.customSecondaryColor ?? UIColor(hex: "#F9EBEF")
    }
    
    static var whiteColor: UIColor {
        return AppProtecttBottomViewController.customBackgroundColor ?? UIColor(hex: "#FFFFFF")
    }
    
    static let labelColor = UIColor(hex: "#000000")
    static let reviewLabel = UIColor(hex: "#EB0000")
    
    static let grayColor = UIColor(hex: "#404040")
    
    static let descriptionBGColor = UIColor(hex: "#FBEBEA")
    static let suggestionBGColor = UIColor(hex: "#FFF7E4")
    
    static func appTextColor(defaultColor: UIColor) -> UIColor {
        return AppProtecttBottomViewController.customTextColor ?? defaultColor
    }
    
    convenience init(hex: String, alpha: CGFloat = 1.0) {
        var cleanedHex = hex.trimmingCharacters(in: .whitespacesAndNewlines).uppercased()
        if cleanedHex.hasPrefix("#") { cleanedHex.removeFirst() }
        
        var rgb: UInt64 = 0
        Scanner(string: cleanedHex).scanHexInt64(&rgb)
        
        let r = CGFloat((rgb & 0xFF0000) >> 16) / 255.0
        let g = CGFloat((rgb & 0x00FF00) >> 8) / 255.0
        let b = CGFloat(rgb & 0x0000FF) / 255.0
        
        self.init(red: r, green: g, blue: b, alpha: alpha)
    }
}

extension UIFont {
    
    static func appFont(size: CGFloat, weight: UIFont.Weight = .regular) -> UIFont {
        if let customFont = AppProtecttBottomViewController.customFontName {
            return UIFont(name: customFont, size: size) ?? UIFont.systemFont(ofSize: size, weight: weight)
        }
        switch weight {
        case .bold: return latoBold(size: size)
        case .medium: return latoMedium(size: size)
        default: return latoRegular(size: size)
        }
    }
    
    static func latoRegular(size: CGFloat) -> UIFont {
        if let customFont = AppProtecttBottomViewController.customFontName {
            return UIFont(name: customFont, size: size) ?? UIFont.systemFont(ofSize: size)
        }
        return UIFont(name: "Lato-Regular", size: size) ?? UIFont.systemFont(ofSize: size)
    }
    
    static func latoMedium(size: CGFloat) -> UIFont {
        if let customFont = AppProtecttBottomViewController.customFontName {
            return UIFont(name: customFont, size: size) ?? UIFont.systemFont(ofSize: size, weight: .medium)
        }
        return UIFont(name: "Lato-Medium", size: size) ?? UIFont.systemFont(ofSize: size, weight: .medium)
    }
    
    static func latoBold(size: CGFloat) -> UIFont {
        if let customFont = AppProtecttBottomViewController.customFontName {
            return UIFont(name: customFont, size: size) ?? UIFont.systemFont(ofSize: size, weight: .bold)
        }
        return UIFont(name: "Lato-Bold", size: size) ?? UIFont.systemFont(ofSize: size, weight: .bold)
    }
}



class AppProtecttErrorAlertViewController: UIViewController {
    
    var alertTitle: String?
    var alertMessage: String?
    
    private let backgroundView = UIView()
    private let alertView = UIView()

    override func viewDidLoad() {
        super.viewDidLoad()
        setupBackground()
        setupAlertView()
    }
    
    private func setupBackground() {
        view.backgroundColor = UIColor.black.withAlphaComponent(0.4)
    }
    
    private func setupAlertView() {
        alertView.backgroundColor = .whiteColor
        alertView.layer.cornerRadius = 13
        alertView.translatesAutoresizingMaskIntoConstraints = false
        alertView.layer.shadowColor = UIColor.black.cgColor
        alertView.layer.shadowOpacity = 0.3
        alertView.layer.shadowOffset = CGSize(width: 0, height: 2)
        alertView.layer.shadowRadius = 6
        
        view.addSubview(alertView)
        
        NSLayoutConstraint.activate([
            alertView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            alertView.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            alertView.widthAnchor.constraint(equalToConstant: 270)
        ])
        
        // Title label
        let titleLabel = UILabel()
        titleLabel.text = alertTitle
        titleLabel.font = UIFont.appFont(size: 17, weight: .bold)
        titleLabel.textAlignment = .center
        titleLabel.numberOfLines = 0
        
        // Message label
        let messageLabel = UILabel()
        messageLabel.text = alertMessage
        messageLabel.font = UIFont.appFont(size: 14)
        messageLabel.textAlignment = .center
        messageLabel.numberOfLines = 0
        messageLabel.textColor = .appTextColor(defaultColor: .labelColor)
        
        // Stack view
        let stackView = UIStackView(arrangedSubviews: [titleLabel, messageLabel])
        stackView.axis = .vertical
        stackView.spacing = 8
        stackView.translatesAutoresizingMaskIntoConstraints = false
        
        alertView.addSubview(stackView)
        
        NSLayoutConstraint.activate([
            stackView.topAnchor.constraint(equalTo: alertView.topAnchor, constant: 20),
            stackView.leadingAnchor.constraint(equalTo: alertView.leadingAnchor, constant: 16),
            stackView.trailingAnchor.constraint(equalTo: alertView.trailingAnchor, constant: -16),
            stackView.bottomAnchor.constraint(equalTo: alertView.bottomAnchor, constant: -20)
        ])
    }
}
extension AppProtecttBottomViewController {
    
    @objc class func setCustomTheme(
        fontName: String? = nil,
        textColor: UIColor? = nil,
        primaryColor: UIColor = UIColor(red: 0.68, green: 0.06, blue: 0.07, alpha: 1.0),
        secondaryColor: UIColor = UIColor(red: 0.98, green: 0.92, blue: 0.94, alpha: 1.0),
        backgroundColor: UIColor = .white
    ) {
        customFontName = fontName
        customTextColor = textColor
        customPrimaryColor = primaryColor
        customSecondaryColor = secondaryColor
        customBackgroundColor = backgroundColor
    }
}
