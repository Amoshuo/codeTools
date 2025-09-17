//
//  UITextView+Placeholder.h
//  PumpkinFilmMac
//
//  Created by 王硕 on 2025/9/17.
//  Copyright © 2025 vcinema. All rights reserved.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface UITextView (Placeholder)

@property (nonatomic, strong) UILabel *placeholderLabel;

- (void)setPlaceholder:(NSString *)placeholder;
/// 光标颜色
- (void)setTextViewCursorColor:(UIColor *)color;

@end

NS_ASSUME_NONNULL_END
