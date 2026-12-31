//
//  AppDelegate.m
//  viewsdemo
//
//  Created by admin on 2026/12/30.
//

#import "AppDelegate.h"

@interface AppDelegate ()

@end

@implementation AppDelegate

//应用程序声明周期开始=====目前只管程序。UI的内容不再负责

- (BOOL)application:(UIApplication *)application didFinishLaunchingWithOptions:(NSDictionary *)launchOptions {
    // Override point for customization after application launch.
    //UIApplication对象实例化之后，程序自动调用的方法
    NSLog(@"UIApplication对象实例化");
    return YES;
}

- (void)applicationWillResignActive:(UIApplication *)application {
    //应用程序即将进入非活跃状态，在此期间，应用程序不接受消息或者事件，比如电话来了，锁屏了。支持后台运行
    NSLog(@"UIApplication对象即将进入非活跃状态");
}

- (void) applicationDidEnterBackground:(UIApplication *)application {
    //应用程序进入后台运行时调用，如果你的应用程序支持后台运行，音乐播放器
    NSLog(@"UIApplication对象进入后台");
}

- (void) applicationWillEnterForeground:(UIApplication *)application {
    // 应用程序进入前台时运行
    NSLog(@"应用程序进入前台");
}

- (void) applicationDidBecomeActive:(UIApplication *)application {
    // 当应用程序进入活跃状态运行
    NSLog(@"应用程序进入活跃");
}

- (void) applicationWillTerminate:(UIApplication *)application {
    //程序退出时需要调用
    NSLog(@"应用程序退出");
}

//应用程序声明周期结束=====


#pragma mark - UISceneSession lifecycle


- (UISceneConfiguration *)application:(UIApplication *)application configurationForConnectingSceneSession:(UISceneSession *)connectingSceneSession options:(UISceneConnectionOptions *)options {
    // Called when a new scene session is being created.
    // Use this method to select a configuration to create the new scene with.
    return [[UISceneConfiguration alloc] initWithName:@"Default Configuration" sessionRole:connectingSceneSession.role];
}


- (void)application:(UIApplication *)application didDiscardSceneSessions:(NSSet<UISceneSession *> *)sceneSessions {
    // Called when the user discards a scene session.
    // If any sessions were discarded while the application was not running, this will be called shortly after application:didFinishLaunchingWithOptions.
    // Use this method to release any resources that were specific to the discarded scenes, as they will not return.
}


@end
