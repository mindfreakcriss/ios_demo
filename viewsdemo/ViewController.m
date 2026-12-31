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

#define ScreenWidth [UIScreen mainScreen].bounds.size.width
#define ScreenHeight [UIScreen mainScreen].bounds.size.height

/**
 布局建议
 使用CGRectMake(x,y,width,height)设置位置尺寸
 对于居中元素，view.center = self.view.center
 使用 [UIScreen mainScreen].bounds 获取屏幕尺寸
 */

//1 初始化，代码创建是调用
//-(instancetype) initWithNibName:(NSString *)nibNameOrNil bundle:(NSBundle *)nibBundleOrNil {
//    self = [super initWithNibName:<#nibNameOrNil#> bundle:<#nibBundleOrNil#>];
//    if (self) {
//        //初始化配置，数据
//    }
//    return self;
//}

//2:加载视图，视图首次创建，懒加载，如果重写，不能为空
//-(void) loadView {
//    
//}


//3: 视图加载完成，初始化布局，控件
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
//    CGFloat width = [UIScreen mainScreen].bounds.size.width;//拿到屏幕宽度
//    UIView *myView = [[ UIView alloc] initWithFrame:CGRectMake(0,100, width, 200)];
//    myView.backgroundColor = [UIColor redColor];
//    myView.alpha = 0.5;
//    [self.view addSubview:myView];
    
    //显示label
//    UILabel *label = [ [UILabel alloc] initWithFrame:CGRectMake(200, 100, 150, 50)]; //位置设置
//    label.backgroundColor = [UIColor yellowColor];
//    label.text = @"我是字符串";
//    label.textAlignment = NSTextAlignmentCenter; //对齐方式，可以跳过去看具体的值
//    label.textColor = [UIColor purpleColor];
//    label.font = [UIFont systemFontOfSize:14];
//    [self.view addSubview:label];
    
    //UILabel文字计算高度
//    NSString *str = @"这是一句话可以很长。。。。。。";
//    CGSize strSize = [str boundingRectWithSize:CGSizeMake(ScreenWidth, 500) options:NSStringDrawingUsesLineFragmentOrigin attributes:@{NSFontAttributeName:[UIFont systemFontOfSize:14]} context:nil].size;
    
    //UIbutton
    UIButton *btn = [ [UIButton alloc] initWithFrame:CGRectMake(100, 100, 60, 60)];
    btn.backgroundColor = [UIColor greenColor];
    [btn setTitle:@"登陆" forState:UIControlStateNormal];
    //[btn setTitle:@"已点击" forState:UIControlStateHighlighted];
    //添加点击事件
    [btn addTarget:self action:@selector(btnClick:) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:btn];
    
    //UIImage
//    UIImageView *imageView = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"image.png"]];
//    imageView.frame = CGRectMake(50, 50, 150, 100); //这样会失真
//    imageView.backgroundColor = [UIColor yellowColor];
//    imageView.contentMode = UIViewContentModeScaleAspectFit; //自适应，图片内容属性
//    [self.view addSubview:imageView];
    
//    int columns = 3;
//    CGFloat gapX = 40;
//    CGFloat gapY = 60;
//    
//    CGFloat w = (ScreenWidth - (columns + 1) * gapX) / 3; //按钮的宽度计算
//    CGFloat h = w;
//    
//    //例子项目
//    for (int i = 0; i< 12; i++) {
//        
//        CGFloat x = (i % columns * (gapX + w)) + gapX;
//        CGFloat y = (i / columns * (gapY + h)) + gapY;
//    
//        //添加图片
//        UIButton *btn = [[UIButton alloc] init];
//        btn.backgroundColor = [UIColor blueColor];
//        btn.frame = CGRectMake(x, y, w, h);
//        [self.view addSubview:btn];
//        
//        //添加文字
//        UILabel *label = [[UILabel alloc] init];
//        label.backgroundColor = [UIColor redColor];
//        //CGRectGetMaxY是常用技巧，表示“某视图底边的 y 坐标”，用来让下一个视图紧贴上一个视图的底部
//        label.frame = CGRectMake(btn.frame.origin.x, CGRectGetMaxY(btn.frame), btn.frame.size.width, 20);
//        [self.view addSubview:label];
//        
//        //添加按钮
//        UIButton *btn2 = [[UIButton alloc] init];
//        btn2.backgroundColor = [UIColor yellowColor];
//        btn2.frame = CGRectMake(btn.frame.origin.x, CGRectGetMaxY(label.frame), label.frame.size.width, 20);
//        [self.view addSubview:btn2];
//    }
}

//按钮绑定事件
-(void)btnClick:(UIButton *) btn {
    NSLog(@"点击了按钮");
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"登陆" message:@"正在登陆" preferredStyle:UIAlertControllerStyleActionSheet];
    [alert addAction: [UIAlertAction actionWithTitle:@"确定" style:UIAlertActionStyleDefault handler:^(UIAlertAction * _Nonnull action) {
        NSLog(@"我已经登陆");
    }]];
     [alert addAction:[UIAlertAction actionWithTitle:@"取消" style:UIAlertActionStyleCancel handler: ^(UIAlertAction * _Nonnull action){
        NSLog(@"取消登陆");
    }]];
    //视图的跳转
    [self presentViewController:alert animated:true completion:nil];
    //核心初始化逻辑，（仅执行1次）
}

//视图的跳转 模态视图，导航控制器-->

//4,视图即将显示，每次显示时调用，如跳转返回
-(void) viewWillAppear:(BOOL)animated
{
    NSLog(@"视图即将出现的时候");
    //更新界面数据，刷新布局
}

//5，视图已经显示（可执行动画，网络请求）
-(void)viewDidAppear:(BOOL)animated
{
    NSLog(@"视图出现的时候");
}

//6,视图即将隐藏
-(void) viewWillDisappear:(BOOL)animated
{
    NSLog(@"视图将要消失的时候");
    //暂停动画，移除监听
}

//7，视图已经隐藏
-(void) viewDidDisappear:(BOOL)animated
{
    NSLog(@"视图已经消失的时候");
}
@end
