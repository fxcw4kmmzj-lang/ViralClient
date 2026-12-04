
#import "ViralPanel.h"
#include "VCConfig.hpp"
#include "VCLogger.hpp"

@implementation ViralPanel

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];

    if (self) {
        self.backgroundColor =
            [UIColor colorWithRed:0.04 green:0.045 blue:0.08 alpha:0.98];

        self.layer.cornerRadius = 16;
        self.layer.borderWidth = 1;
        self.layer.borderColor =
            UIColor.systemPurpleColor.CGColor;

        UILabel *title = [[UILabel alloc]
            initWithFrame:CGRectMake(18, 15, 250, 30)];

        title.text = @"VIRAL CLIENT";
        title.textColor = UIColor.whiteColor;
        title.font = [UIFont boldSystemFontOfSize:22];
        [self addSubview:title];

        UILabel *version = [[UILabel alloc]
            initWithFrame:CGRectMake(18, 48, 250, 20)];

        version.text = @"CUSTOM ENGINE | ARM64";
        version.textColor = UIColor.systemPurpleColor;
        version.font = [UIFont systemFontOfSize:11];
        [self addSubview:version];

        [self addSetting:@"Client enabled" y:85 index:0];
        [self addSetting:@"Telemetry" y:135 index:1];
        [self addSetting:@"Debug logging" y:185 index:2];
    }

    return self;
}

- (void)addSetting:(NSString *)name
                 y:(CGFloat)y
             index:(NSInteger)index {

    UILabel *label = [[UILabel alloc]
        initWithFrame:CGRectMake(18, y, 170, 35)];

    label.text = name;
    label.textColor = UIColor.whiteColor;
    label.font = [UIFont systemFontOfSize:14];
    [self addSubview:label];

    UISwitch *toggle = [[UISwitch alloc]
        initWithFrame:CGRectMake(210, y, 45, 30)];

    toggle.on = YES;
    toggle.transform = CGAffineTransformMakeScale(.8, .8);

    [toggle addAction:[UIAction actionWithHandler:^(__kindof UIAction *a) {
        BOOL value = toggle.isOn;

        switch (index) {
            case 0: Viral::config.enabled = value; break;
            case 1: Viral::config.telemetry = value; break;
            case 2: Viral::config.logging = value; break;
        }

        Viral::Logger::info("Panel setting changed");
    }] forControlEvents:UIControlEventValueChanged];

    [self addSubview:toggle];
}

@end

void VCShowPanel(UIViewController *controller) {
    if (!controller) return;

    dispatch_async(dispatch_get_main_queue(), ^{
        if ([controller.view viewWithTag:918273]) return;

        ViralPanel *panel = [[ViralPanel alloc]
            initWithFrame:CGRectMake(0, 0, 280, 245)];

        panel.tag = 918273;
        panel.center = controller.view.center;
        [controller.view addSubview:panel];
    });
}
