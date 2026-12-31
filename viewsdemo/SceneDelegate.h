//
//  SceneDelegate.h
//  viewsdemo
//
//  Created by admin on 2026/12/30.
//

#import <UIKit/UIKit.h>

@interface SceneDelegate : UIResponder <UIWindowSceneDelegate>

/**
 包含应用功能程序的可视化内容
 为视图和其他应用程序对象在触摸事件中提供了关键性的作用
 与视图控制器一起协作呈现数据
 */
//只需要记得怎拿主window即可
// UIwindow *keyWindow = [UIApplicaiton shareApplication].keyWindow
@property (strong, nonatomic) UIWindow * window;

@end

