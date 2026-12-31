//
//  ViewController.m
//  viewsdemo
//
//  Created by admin on 2026/12/30.
//

#import "ViewController.h"

@interface ViewController ()

@end
/*
 应用程序声明周期
              Not Running
 Foreground
               inactive
                  |
                  |
                Active
 
 Backgroud
              
 
 */



@implementation ViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    //【编写界面第一种方法】
    //1:获取xib文件，是一个数组，类似于一个xml文件
    NSArray *views = [[NSBundle mainBundle] loadNibNamed:@"MyView" owner:nil options:nil ];
    //2:拿到我们需要的视图
    UIView *myView = views.firstObject;
    //3:将view添加到视图控制器的子视图
    [self.view addSubview:myView];
}


@end
