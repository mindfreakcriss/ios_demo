//
//  main.m
//  viewsdemo
//
//  Created by admin on 2026/12/30.
//

#import <UIKit/UIKit.h>
#import "AppDelegate.h"
//几乎不怎么需要修改内容
int main(int argc, char * argv[]) {
    NSString * appDelegateClassName;
    @autoreleasepool {
        // Setup code that might create autoreleased objects goes here.
        appDelegateClassName = NSStringFromClass([AppDelegate class]);
    }
    return UIApplicationMain(argc, argv, nil, appDelegateClassName);
}
