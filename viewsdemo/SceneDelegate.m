//
//  SceneDelegate.m
//  viewsdemo
//
//  Created by admin on 2026/12/30.
//

#import "SceneDelegate.h"

//导入控制器类
#import "ViewController.h"

@interface SceneDelegate ()

@end

@implementation SceneDelegate

//场景（Scene）声明周期开始=====
//iOS 13 之后，开启 Scene 机制的项目，应用前后台/活跃等生命周期由 SceneDelegate 回调，AppDelegate 里的那套不再触发

- (void)scene:(UIScene *)scene willConnectToSession:(UISceneSession *)session options:(UISceneConnectionOptions *)connectionOptions {
    //场景即将连接（创建窗口界面）时调用，相当于场景的"初始化"
    
    //创建window，必须绑定到当前的windowScene，否则不会被渲染（黑屏）
    UIWindowScene *windowScene = (UIWindowScene *)scene;
    self.window = [[UIWindow alloc] initWithWindowScene:windowScene];
    //设置背景颜色
    self.window.backgroundColor = [UIColor yellowColor];

    //设置根视图控制器
    ViewController *vc = [[ViewController alloc] init];
    self.window.rootViewController = vc;

    //最后再将window设置可见并且成为主窗口
    [self.window makeKeyAndVisible];
    
    NSLog(@"场景即将连接");
}


- (void)sceneDidDisconnect:(UIScene *)scene {
    //场景被系统释放时调用（通常在进入后台后一段时间）
    NSLog(@"场景已断开");
}


- (void)sceneDidBecomeActive:(UIScene *)scene {
    //场景进入活跃状态时调用
    NSLog(@"场景进入活跃");
}


- (void)sceneWillResignActive:(UIScene *)scene {
    //场景即将进入非活跃状态时调用，比如来电话、下拉通知栏
    NSLog(@"场景即将进入非活跃状态");
}


- (void)sceneWillEnterForeground:(UIScene *)scene {
    //场景即将进入前台时调用
    NSLog(@"场景即将进入前台");
}


- (void)sceneDidEnterBackground:(UIScene *)scene {
    //场景进入后台时调用
    NSLog(@"场景进入后台");
}
//场景声明周期结束=====


@end
