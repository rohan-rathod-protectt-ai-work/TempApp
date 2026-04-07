//
//  AppProtecttHandler.swift
//
//  Created on 10/11/25.
//
//  Handler Version - V4.0.5

import UIKit
import Foundation
import AppProtecttXC
import CoreLocation

@objc class AppProtecttHandler: NSObject {
    
    private static var responseObjectArray : Set<AppProtecttResponseObject>? = Set<AppProtecttResponseObject>()
    private static var isAlertShown = false
    private static var currentAlertID = ""
    private static var alertArrayId: [String] = ["9999"]
    private static var blockAlert: [AppProtecttResponseObject] = [AppProtecttResponseObject]()
    private static var allVulneribilities: [AppProtecttResponseObject] = [AppProtecttResponseObject]()
    private static var skippedArrayList : Set<AppProtecttResponseObject>? = Set<AppProtecttResponseObject>()
    private static var skippedAlertCodes: Set<String> = Set<String>()
    
    private static var isAlertPresented = false
    
    private static var lastAlertCode = ""
    
    private static var skippedVulnerabilityArray = [String]()
    
    // Custom Font and Color Settings
//    internal static var customFontName: String?
//    internal static var customTextColor: UIColor?
//    internal static var customPrimaryColor: UIColor?
//    internal static var customSecondaryColor: UIColor?
//    internal static var customBackgroundColor: UIColor?
    
    private static let queue = DispatchQueue(label: "com.appProtectt.responseQueue", attributes: .concurrent)
    
    static let shared = AppProtecttHandler()
    private static var closeVulnerability = false
    
   // ---------New 4.X changes-----------
    // Define the BuildFlavour enum
    @objc enum AppProtecttBuildFlavour: Int, CaseIterable {
        case dev
        case prod
        
        // Optional: Add a computed property to get string representation
        var stringValue: String {
            switch self {
            case .dev:
                return "nonprod"
            case .prod:
                return "prod"
            }
        }
    }
    //---------New 4.X changes-----------
    
    class func showSDKVersion(){
        print("SDK Version : \(AppProtectt.shared.getSDKVersion() ?? "")")
    }
    
    @objc class func initializeAppProtectt(withClientId clientId: String?, channelId: String?, appName: String?, packageName: String? = nil, password: String?, licenseKey: String?,teamid: [String], buildFlavour: AppProtecttBuildFlavour) {
        
        requestLocationPermissionForUnsecuredWIFI()
        
        // ---------New UI Modification Functions-----------
         AppProtecttBottomViewController.setCustomTheme(fontName: "Arial-BoldMT", textColor: .black, primaryColor: .systemCyan, secondaryColor: .systemTeal, backgroundColor: .white)
    
        if #available(iOS 13.0, *) {
            NotificationCenter.default.addObserver(self, selector: #selector(willResignActive), name: UIScene.didEnterBackgroundNotification, object: nil)
        }else {
            NotificationCenter.default.addObserver(self, selector: #selector(willResignActive), name: UIApplication.didEnterBackgroundNotification, object: nil)
        }
        // ---------New 4.X changes-----------
        let flavourString = buildFlavour.stringValue
        let bundleid = packageName ?? Bundle.main.bundleIdentifier ?? ""
        // ---------New 4.X changes-----------
        AppProtectt.shared.initializeSDK(ClientId: clientId, channelId: channelId, appName: appName, packageName: bundleid, username: channelId, password: password, licenseKey: licenseKey, buildFlavour: flavourString, teamid: teamid, responseCallback: { response, error in
            
            queue.async(flags: .barrier) {
                if let response = response {
                
                    // ---------New 4.X changes-----------
                    // Erro - 00X Handling
                    let statusdecription = response.statusDesc
                    if statusdecription == "Developer HeadsUp"{
                        displayErrorView(withTitle: response.vulnerabilityTitle, message: response.vulnerabilityMessage)
                    }
                    else{
                        // ---------New 4.X changes-----------
                    if response.vulnerabilityCode    !=  nil {
                        
                        let pred = NSPredicate(format: "vulnerabilityCode = %@", response.vulnerabilityCode ?? "")
                        let matches = responseObjectArray?.filter({ responseObjectArray in
                            return pred.evaluate(with: responseObjectArray)
                        })
                        
                        if matches?.count == 0 {
                            if responseObjectArray == nil {
                                responseObjectArray = Set<AppProtecttResponseObject>()
                            }
                            responseObjectArray?.insert(response)
                        }
                        //Handler close vul
                        if response.vulnerabilityActionRequired == "Close" && !closeVulnerability{
                            closeVulnerability = true
                            handleCloseVul(response)
                        }
                        
                        if responseObjectArray?.count != 0 {
                            let responseObject = responseObjectArray?.filter { $0.vulnerabilityCode == response.vulnerabilityCode }
                            setUpAlert(responseObject?.first)
                        }
                    } else {
                        if response.vulnerabilityResponse == .None{
                            DispatchQueue.main.async {
                                guard let currentVC = getTopViewController() else { return }
                                
                                if currentVC is AppProtecttBottomViewController {
                                    currentVC.dismiss(animated: true) {
                                        DispatchQueue.main.async {  // Ensure state updates are on the main thread
                                            isAlertPresented = false
                                            isAlertShown = false
                                            responseObjectArray?.removeAll()
                                            allVulneribilities.removeAll()
                                        }
                                    }
                                }
                            }
                            
                        }
                        else{
                        }
                    }
                }
                }
            }
        })
    }
    
    static func handleCloseVul( _ model: AppProtecttResponseObject?) {
           DispatchQueue.main.async {
               if let topViewController = getTopViewController(), topViewController is AppProtecttBottomViewController {
                   if isAlertShown == false {
                   } else {
                       getTopViewController()?.dismiss(animated: true) {
                           isAlertShown = false
                           setUpAlert(model)
                       }
                   }
               } else {
               }
           }
       }
    
    // Call this Function on RootVC
   @objc class func retainAlert(){
        
        let currentVulId = (AppProtectt.shared.skippedVulnerability()) as String
        let arrayOfId = currentVulId.components(separatedBy: "-")
        if !currentVulId.isEmpty{
            for value in arrayOfId {
                allVulneribilities = allVulneribilities.filter{  (($0.vulnerabilityCode?.contains(value)) == nil) }
            }
        }
        for model in allVulneribilities{
            setUpAlert(model)
        }
    }
    
    class func showUnskippedAlerts() {
        guard let finalResponseArray = AppProtecttHandler.responseObjectArray, finalResponseArray.count > 0 else {
            return
        }
        
        // Iterate through unskipped alerts and display them
        for responseObject in finalResponseArray {
            // Check if the alert is skipped
            if skippedAlertCodes.contains(responseObject.vulnerabilityCode ?? "") {
                // Show the alert
                setUpAlert(responseObject)
            }
        }
    }
    
    class func getTopViewController() -> UIViewController? {
        
        if #available(iOS 13.0, *) {
                if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
                   let keyWindow = windowScene.windows.first(where: { $0.isKeyWindow }) {
                    return self.topViewController(withRootViewController: keyWindow.rootViewController)
                }
            } else {
                if let keyWindow = UIApplication.shared.keyWindow {
                    return self.topViewController(withRootViewController: keyWindow.rootViewController)
                }
            }
            return nil
//        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
//           let keyWindow = windowScene.windows.first(where: { $0.isKeyWindow }) {
//            return self.topViewController(withRootViewController: keyWindow.rootViewController)
//        }
//        return nil
   //     return self.topViewController(withRootViewController: UIApplication.shared.keyWindow?.rootViewController)
    }
    
    class func topViewController(withRootViewController rootViewController: UIViewController?) -> UIViewController? {
        if rootViewController is UITabBarController {
            let tabBarController = rootViewController as? UITabBarController
            return topViewController(withRootViewController: tabBarController?.selectedViewController)
        } else if rootViewController is UINavigationController {
            let navigationController = rootViewController as? UINavigationController
            return topViewController(withRootViewController: navigationController?.visibleViewController)
        } else if rootViewController?.presentedViewController != nil {
            let presentedViewController = rootViewController?.presentedViewController
            return topViewController(withRootViewController: presentedViewController)
        } else {
            return rootViewController
        }
    }
//    func sendTrigger() {
//        delegate?.didTriggerAlertFunction()
//    }
    class func displayAlertView(withTitle title: String?, message: String?, ruleAction: String?, ruleId: String) {
        let _:Int  = Int(ruleId) ?? 0
        
        if #available(iOS 11.0, *) {
            
            DispatchQueue.main.async {
                let vc = AppProtecttBottomViewController()
                
                vc.modalPresentationStyle = .overCurrentContext
                vc.isCloseAction = closeVulnerability
                isAlertShown = true
                if let topViewController = getTopViewController(), topViewController is AppProtecttBottomViewController {
                    
                }
                else{
                    if let topVC = getTopViewController() {
                                topVC.present(vc, animated: false) {
                                    vc.view.window?.bringSubviewToFront(vc.view)
                                }
                            }
                        }
            }
            
        } else {
            // Fallback on earlier versions
        }
        
        isAlertShown = true
    }
    
    class func skipAlert(ruleId : Int,isHarmAppSkip : Bool,permissionStatus: String,isLocationPermission: Bool, adaptiveAccept: Bool ){
        
        let ruleIDObject:Int  = ruleId
        AppProtectt.shared.skipVulnerability(ruleId: Int(Int32(ruleIDObject)), permissionStatus: permissionStatus, isLocationPermission: isLocationPermission, isHarmAppSkip: false, adaptiveAccept: adaptiveAccept) { isSuccess, error in
            if isSuccess {
                isAlertShown = false
             //   let model = responseObjectArray?.filter({$0.vulnerabilityCode != AppProtecttHandler.currentAlertID})
           //     let model = responseObjectArray?.filter { !(skippedArrayList?.contains($0) ?? false) }
                
                //Change because after 5sec issue
                let model = responseObjectArray?.filter({$0.vulnerabilityCode != String(ruleId)})
                responseObjectArray?.removeAll()
                responseObjectArray = model
                if let finalResponseArray = responseObjectArray {
                    if finalResponseArray.count > 0 {
                        let responseObject = Array(finalResponseArray).first
                        DispatchQueue.main.async {
                            
                            let currentVulId = (AppProtectt.shared.skippedVulnerability()) as String
                            let arrayOfId = currentVulId.components(separatedBy: "-")
                            
                            let vulId = responseObject?.vulnerabilityCode
                            if !arrayOfId.contains(vulId ?? ""){
                                setUpAlert(responseObject)
                            }
                            
                        }
                    }
                }
            }
        }
    }
    class func skipAllertarray(ruleId : [String] ,isHarmAppSkip : Bool,permissionStatus: String,isLocationPermission: Bool ){
        
        AppProtectt.shared.skipVulnerabilityarray(ruleId: ruleId, permissionStatus: permissionStatus, isLocationPermission: isLocationPermission, isHarmAppSkip: isHarmAppSkip, completionHandler: { isSuccess, error in
        
       
            
            if isSuccess {
                isAlertShown = false
            }
        })
    }
    class func setUpAlert( _ model: AppProtecttResponseObject?){
        isAlertPresented = true
        if let parm = model {
            AppProtecttHandler.displayAlertView(withTitle: parm.vulnerabilityTitle,
                                                     message: parm.vulnerabilityMessage,
                                                     ruleAction: parm.vulnerabilityActionRequired,
                                                     ruleId: parm.vulnerabilityCode ?? "")
            AppProtecttHandler.currentAlertID = parm.vulnerabilityCode ?? ""
            AppProtecttHandler.skippedArrayList?.insert(parm)
            AppProtecttHandler.alertArrayId.append(parm.vulnerabilityCode ?? "")
        }
        
    }
    
    @objc static func willResignActive() {

    }
    
    @objc static func willEnterForeground() {
        if !isAlertPresented {
            if let finalResponseArray = responseObjectArray, finalResponseArray.count > 0 {
                let responseObject = Array(finalResponseArray).first
                setUpAlert(responseObject)
                isAlertPresented = true
                presentAlertIfNeeded()
                
            }
        }
    }
    
    @objc static func getAppProtecttSSPenablingFlag(updateFlag : Bool) {
         AppProtectt.shared.getSSPenablingFlag(updateFlag: updateFlag )
    }
    
    // Present an alert if needed
    class func presentAlertIfNeeded() {
        guard !isAlertPresented else {
            return
        }
        
        if let finalResponseArray = responseObjectArray, finalResponseArray.count > 0 {
            let responseObject = Array(finalResponseArray).first
            guard responseObject?.vulnerabilityCode != lastAlertCode else {
                return
            }
            
            setUpAlert(responseObject)
            lastAlertCode = responseObject?.vulnerabilityCode ?? ""
            isAlertPresented = true
        }
    }
    
    @objc static func getAppProtecttSignature(uuid:String)->String{
        return AppProtectt.shared.getAppProtecttSignature(uuid)
    }
    
    
    static func preventScreenShot(preventSSPWindow : UIWindow  , statusFlagSSP : String )  {
        AppProtectt.shared.preventScreenShotWindow(preventSSPWindow, statusFlagSSP: statusFlagSSP)
    }
    
    
    class func getHarmAppsList() -> [[AnyHashable:Any]] {
        let harmAppsListArray = AppProtectt.shared.createArrayOfDictionaries()
        return harmAppsListArray
    }
    
    class func getHarmAppsConfigValue() -> [[AnyHashable:Any]] {
        let harmAppsConfigValue = AppProtectt.shared.getHarmAppsConfig()
        return harmAppsConfigValue
        
    }
    
    class func getBlockHarmAppsList() -> [[AnyHashable:Any]] {
        let harmAppsListArray = AppProtectt.shared.createArrayOfDictionariesBlock()
        return harmAppsListArray
    }
    
    class func getWarningHarmAppsList() -> [[AnyHashable:Any]] {
        let harmAppsListArray = AppProtectt.shared.createArrayOfDictionariesWarning()
        return harmAppsListArray
    }
    
    class func getAllScannedVulListValue() -> [[AnyHashable:Any]] {
        let getAllScannedVulListValue = AppProtectt.shared.getAllScannedVulList()
        return getAllScannedVulListValue
        
    }
    
    class func getHarmAppsConfigValueBlock() -> [[AnyHashable:Any]] {
        let harmAppsConfigValue = AppProtectt.shared.getHarmAppsConfigBlock()
        return harmAppsConfigValue
    }
    
    class func getHarmAppsConfigValueWarning() -> [[AnyHashable:Any]] {
        let harmAppsConfigValue = AppProtectt.shared.getHarmAppsConfigWarning()
        return harmAppsConfigValue
    }
    
  @objc  class func updateCustRefId(deviceId : String ){
        AppProtectt.shared.updatecustRefidWith(withCustRefId: deviceId ) { isSuccess, error in
                if isSuccess{
               //     print("Update CustRefId Success")
                }
            }
        }
    
    class func activeCallSSP() -> Bool{
        return AppProtectt.shared.activeCallDetectionSSP()
    }
}

// Customization Extension
//extension AppProtecttHandler {
//    
//    @objc class func setCustomTheme(
//        fontName: String? = nil,
//        textColor: UIColor? = nil,
//        primaryColor: UIColor = UIColor(red: 0.68, green: 0.06, blue: 0.07, alpha: 1.0),
//        secondaryColor: UIColor = UIColor(red: 0.98, green: 0.92, blue: 0.94, alpha: 1.0),
//        backgroundColor: UIColor = .white
//    ) {
//        AppProtecttHandler.customFontName = fontName
//        AppProtecttHandler.customTextColor = textColor
//        AppProtecttHandler.customPrimaryColor = primaryColor
//        AppProtecttHandler.customSecondaryColor = secondaryColor
//        AppProtecttHandler.customBackgroundColor = backgroundColor
//    }
//}

//---------New 4.X changes-----------
extension AppProtecttHandler {
    
    @objc static func updateAttestKeyID(developerKeyID : String ){
        AppProtectt.shared.updateAttestKeyID(withAttestKeyID: developerKeyID ) { isSuccess, error in
                if isSuccess{
               //     print("Update CustRefId Success")
                }
            }
        }
    
    @objc static func enableScreenshotPrevention(customWindow: UIWindow?) {
            let workItem = DispatchWorkItem {
                if let window = customWindow {
                    if let foundView = window.viewWithTag(0xDADBF) {
                      
                    } else {
                        window.tag = 0xDADBF
                        AppProtecttHandler.preventScreenShot(preventSSPWindow: window,statusFlagSSP: "0")
                    }
                }
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 2.0, execute: workItem)
        }
    
    @objc static func displayErrorView(withTitle title: String?, message: String?) {
        if #available(iOS 11.0, *) {
            DispatchQueue.main.async {
                guard let topVC = getTopViewController() else { return }

                // Check if the alert is already being shown
                if topVC is AppProtecttErrorAlertViewController {
                    return
                }

                let vc = AppProtecttErrorAlertViewController()
                vc.alertTitle = title
                vc.alertMessage = message
                vc.modalPresentationStyle = .overCurrentContext

                topVC.present(vc, animated: false) {
                    vc.view.window?.bringSubviewToFront(vc.view)
                }
            }
        } else {
            // Fallback on earlier versions if needed
        }
    }
    
    @objc static func requestLocationPermissionForUnsecuredWIFI() {
            let locationmanager = CLLocationManager()
            
            if Bundle.main.object(forInfoDictionaryKey: "NSLocationWhenInUseUsageDescription") == nil {
                print("Missing NSLocationWhenInUseUsageDescription in Info.plist. Please add it.")
            }else{
                locationmanager.requestWhenInUseAuthorization()
            }
            if Bundle.main.object(forInfoDictionaryKey: "NSLocationAlwaysAndWhenInUseUsageDescription") == nil {
                print("Missing NSLocationWhenInUseUsageDescription in Info.plist. Please add it.")
            }else{
                locationmanager.requestAlwaysAuthorization()
            }
        }
}
//---------New 4.X changes-----------

