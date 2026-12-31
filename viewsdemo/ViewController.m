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
//    NSArray *views = [[NSBundle mainBundle] loadNibNamed:@"MyView" owner:nil options:nil ];
//    //2:拿到我们需要的视图
//    UIView *myView = views.firstObject;
//    //3:将view添加到视图控制器的子视图
//    [self.view addSubview:myView];
    
    //【编写界面的第二种方法】
    CGFloat width = [UIScreen mainScreen].bounds.size.width;//拿到屏幕宽度
    UIView *myView = [[ UIView alloc] initWithFrame:CGRectMake(0,100, width, 200)];
    myView.backgroundColor = [UIColor redColor];
    myView.alpha = 0.5;
    [self.view addSubview:myView];
}

//视图的跳转 模态视图，导航控制器-->

//视图的生命周期
-(void) viewWillAppear:(BOOL)animated
{
    NSLog(@"视图即将出现的时候");
}

-(void)viewDidAppear:(BOOL)animated
{
    NSLog(@"视图出现的时候");
}

-(void) viewWillDisappear:(BOOL)animated
{
    NSLog(@"视图将要消失的时候");
}

-(void) viewDidDisappear:(BOOL)animated
{
    NSLog(@"视图已经消失的时候");
}

-(void) viewWillLayoutSubviews
{
    NSLog(@"视图将要载入子视图的时候");
}

-(void) viewDidLayoutSubviews
{
    NSLog(@"视图将要消失的时候");
}


@end
