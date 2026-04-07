//
//  AppDelegate.swift
//  TempApp
//
//  Created by EXT1019 on 26/03/26.
//

import UIKit

@main
class AppDelegate: UIResponder, UIApplicationDelegate {

    var window: UIWindow?
    func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication
            .LaunchOptionsKey: Any]?
    ) -> Bool {
        // Override point for customization after application launch.

        AppProtecttHandler.initializeAppProtectt(
            withClientId: "15",
            channelId: "1501",
            appName: "TestClient1501",
            password: "f89e2d511390414a91a89fc5e0f8f315",
            licenseKey: "10090cb7-27ba-4f5d-8b42-e94a5d0331c5",
            teamid: [" ", " ", " ", " ", " ", " ", " ", " ", " ", " "],
            buildFlavour: .dev
        )

        DispatchQueue.main.asyncAfter(deadline: .now() + 3.0) {
            let deviceID =
                UIDevice.current.identifierForVendor?.uuidString
                ?? "Unkown Device"
            AppProtecttHandler.updateCustRefId(deviceId: deviceID)
        }

        AppProtecttHandler.enableScreenshotPrevention(customWindow: self.window)

        return true
    }

    // MARK: UISceneSession Lifecycle

    func application(
        _ application: UIApplication,
        configurationForConnecting connectingSceneSession: UISceneSession,
        options: UIScene.ConnectionOptions
    ) -> UISceneConfiguration {
        // Called when a new scene session is being created.
        // Use this method to select a configuration to create the new scene with.
        return UISceneConfiguration(
            name: "Default Configuration",
            sessionRole: connectingSceneSession.role
        )
    }

    func application(
        _ application: UIApplication,
        didDiscardSceneSessions sceneSessions: Set<UISceneSession>
    ) {
        // Called when the user discards a scene session.
        // If any sessions were discarded while the application was not running, this will be called shortly after application:didFinishLaunchingWithOptions.
        // Use this method to release any resources that were specific to the discarded scenes, as they will not return.
    }

}
