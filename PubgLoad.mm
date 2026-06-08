#import "PubgLoad.h"
#import "mahoa.h"
#import "metalbiew.h"
extern bool MenDeal;

@interface ImGuiLoad ()
@property(nonatomic, strong) metalbiew *vna;
@end

@implementation ImGuiLoad
#define kWidth [UIScreen mainScreen].bounds.size.width
#define kHeight [UIScreen mainScreen].bounds.size.height
static UIImageView *iconImageView;

+ (void)load {
  dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(5 * NSEC_PER_SEC)),
                 dispatch_get_main_queue(), ^{
                   [[self share] initTapGes];
                 });
}

+ (instancetype)share {
  static ImGuiLoad *tool;
  static dispatch_once_t onceToken;
  dispatch_once(&onceToken, ^{
    tool = [[ImGuiLoad alloc] init];
  });
  return tool;
}

- (void)initTapGes {
  // 1. THIẾT LẬP KÍCH THƯỚC ICON (Bạn có thể đổi số 70 thành bất kỳ size nào
  // bạn muốn)
  CGFloat iconSize = 50.0;
  iconImageView = [[UIImageView alloc]
      initWithFrame:CGRectMake(10, 10, iconSize, iconSize)];

  // 2. ÉP ẢNH CO GIÃN THEO KHUNG (Quan trọng nhất để ảnh to lên)
  iconImageView.contentMode = UIViewContentModeScaleAspectFill;

  // Tạo hình tròn
  iconImageView.layer.cornerRadius = iconSize / 2.0;
  iconImageView.layer.masksToBounds = YES;
  iconImageView.userInteractionEnabled = YES;
  iconImageView.backgroundColor =
      [UIColor colorWithWhite:0 alpha:0.3]; // Nền mờ tạm thời khi chờ tải ảnh

  // Thêm chức năng vuốt và chạm
  [iconImageView
      addGestureRecognizer:[[UIPanGestureRecognizer alloc]
                               initWithTarget:self
                                       action:@selector(handlePan:)]];
  [iconImageView addGestureRecognizer:[[UITapGestureRecognizer alloc]
                                          initWithTarget:self
                                                  action:@selector(show)]];

  // Đẩy icon ra màn hình chính
  [[UIApplication sharedApplication].keyWindow addSubview:iconImageView];

  // =================================================================
  // 3. TẢI ẢNH TỪ URL (CHẠY NGẦM ĐỂ KHÔNG BỊ ĐƠ GAME)
  // =================================================================
  NSString *imageUrlString =
      @"https://i.postimg.cc/NMnQpPWg/43A04249-6A5B-42F3-9C4C-69608670B1D7.png"; // <-- THAY LINK ẢNH CỦA
                                                      // BẠN VÀO ĐÂY
  NSURL *imageUrl = [NSURL URLWithString:imageUrlString];

  // Mở một luồng chạy ngầm để tải dữ liệu
  dispatch_async(
      dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_DEFAULT, 0), ^{
        NSData *imageData = [NSData dataWithContentsOfURL:imageUrl];

        if (imageData) {
          UIImage *downloadedImage = [UIImage imageWithData:imageData];

          // Tải xong thì đưa ảnh lên màn hình (Bắt buộc phải trả về Main
          // Thread)
          dispatch_async(dispatch_get_main_queue(), ^{
            iconImageView.image = downloadedImage;
            iconImageView.backgroundColor =
                [UIColor clearColor]; // Xóa nền mờ đi
          });
        }
      });
}

- (void)show {
  if (!_vna) {
    metalbiew *vc = [[metalbiew alloc] init];
    _vna = vc;
  }

  if (MenDeal == true) {
    MenDeal = false;
  } else {
    MenDeal = true;
    [[UIApplication sharedApplication].windows[0].rootViewController.view
        addSubview:_vna.view];
  }
}

- (void)handlePan:(UIPanGestureRecognizer *)gesture {
  CGPoint translation = [gesture translationInView:iconImageView.superview];
  CGPoint newCenter = CGPointMake(iconImageView.center.x + translation.x,
                                  iconImageView.center.y + translation.y);
  CGRect superviewBounds = iconImageView.superview.bounds;
  CGFloat halfIconWidth = iconImageView.bounds.size.width / 2.0;
  CGFloat halfIconHeight = iconImageView.bounds.size.height / 2.0;
  CGFloat minX = halfIconWidth;
  CGFloat maxX = superviewBounds.size.width - halfIconWidth;
  CGFloat minY = halfIconHeight;
  CGFloat maxY = superviewBounds.size.height - halfIconHeight;
  newCenter.x = MAX(minX, MIN(newCenter.x, maxX));
  newCenter.y = MAX(minY, MIN(newCenter.y, maxY));
  iconImageView.center = newCenter;
  [gesture setTranslation:CGPointZero inView:iconImageView.superview];
}
@end