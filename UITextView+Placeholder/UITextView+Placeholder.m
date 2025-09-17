//
//  UITextView+Placeholder.m
//  PumpkinFilmMac
//
//  Created by 王硕 on 2025/9/17.
//  Copyright © 2025 vcinema. All rights reserved.
//

#import "UITextView+Placeholder.h"
#import <objc/runtime.h>
@import Masonry;

@implementation UITextView (Placeholder)


- (UILabel *)placeholderLabel {
    return objc_getAssociatedObject(self, @selector(placeholderLabel));
}

- (void)setPlaceholderLabel:(UILabel *)placeholderLabel {
    objc_setAssociatedObject(self, @selector(placeholderLabel), placeholderLabel, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
}

- (void)setPlaceholder:(NSString *)placeholder {
    if (!self.placeholderLabel) {
        UILabel *label = [[UILabel alloc] init];
        label.textColor = [UIColor colorWithHexString:@"#9f9f9f"];
        label.numberOfLines = 0;
        label.font = self.font ? self.font : kFont(13);
        label.translatesAutoresizingMaskIntoConstraints = NO;
        [self addSubview:label];
        [self setPlaceholderLabel:label];
        
        // Masonry 约束
       [label mas_makeConstraints:^(MASConstraintMaker *make) {
           make.left.equalTo(self).offset(self.textContainerInset.left + 5);
           make.top.equalTo(self).offset(self.textContainerInset.top);
           make.right.lessThanOrEqualTo(self).offset(-5);
       }];
        
        // 监听输入变化
        [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(textDidChange:) name:UITextViewTextDidChangeNotification object:self];
    }
    self.placeholderLabel.text = placeholder;
    self.placeholderLabel.hidden = self.text.length > 0;
}

- (void)textDidChange:(NSNotification *)notification {
    self.placeholderLabel.hidden = self.text.length > 0;
}

/// 光标颜色
- (void)setTextViewCursorColor:(UIColor *)color {
#if TARGET_OS_MACCATALYST
    NSObject * obj = [self valueForKey:@"textInputTraits"];
    [obj setValue:color forKey:@"insertionPointColor"];
#endif
}

@end
