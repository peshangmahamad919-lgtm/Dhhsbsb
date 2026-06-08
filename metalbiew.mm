#import "ESP/metalbiew.h"
#include "ESP/Icon.h"
#include "ESP/Iconcpp.h"
#import "ESP/ImageData.h"
#include "ESP/Include.h"
#import "ESP/PubgLoad.h"
#include "ESP/Tools.h"
#import "ESP/UE4.h"
#include "ESP/Vector2.hpp"
#include "ESP/Vector3.hpp"
#include "ESP/ico_font.h"
#import "ESP/imgui/stb_image.h"
#include "ESP/imgui_notify.h"
#import "ESP/ini_rw.h"
#import "ESP/mahoa.h"
#import "AntiHex.mm"
#include "ESP/tahoma.h"
#import "PatchNonJB/PatchNonJB.h"
#import "authcheatbot/FCUUID.h"
#import "authcheatbot/FTNotificationIndicator.h"
#import "authcheatbot/MBProgressHUD.h"
#import "authcheatbot/Reachability.h"
#import "authcheatbot/menuButtonConfigLQ.h"
#include "sys/mman.h"
#import <AVFoundation/AVFoundation.h>
#import <CoreTelephony/CTTelephonyNetworkInfo.h>
#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include <string>

#define kWidth [UIScreen mainScreen].bounds.size.width
#define kHeight [UIScreen mainScreen].bounds.size.height
#define timer(sec) dispatch_after(dispatch_time(DISPATCH_TIME_NOW, sec * NSEC_PER_SEC), dispatch_get_main_queue(), ^
NSString *xrpb = NSSENCRYPT("Paste Key...");

#define E(str) _xor_(str).c_str()

#define iPhone8P                                                               \
  ([UIScreen instancesRespondToSelector:@selector(currentMode)]                \
       ? CGSizeEqualToSize(CGSizeMake(1242, 2208),                             \
                           [[UIScreen mainScreen] currentMode].size)           \
       : NO)

NSString *bundle;
uint64_t GUObjectArray;
uint64_t GNameFun;

@interface metalbiew () <MTKViewDelegate>
@property(nonatomic, strong) IBOutlet MTKView *mtkView;
@property(nonatomic, strong) id<MTLDevice> device;
@property(nonatomic, strong) id<MTLCommandQueue> commandQueue;

@end

bool ESPPlayer = false;
bool ShowFov = false;
bool isAimvisual = true;
bool WideView = false;
bool Crosshair = false;
int smoothIndex = 2;
int Istargets = 2;
int WideValue = 100;
float IsAimBotRecc = 1.183f;
float AimBotSpeed = 10.0f;
static int chedoaim = 4;

static uintptr_t Get_module_base() {
  uint32_t count = _dyld_image_count();
  for (int i = 0; i < count; i++) {
    std::string path = (const char *)_dyld_get_image_name(i);
    if (path.find("ShadowTrackerExtra.app/ShadowTrackerExtra") != path.npos) {
      return (uintptr_t)_dyld_get_image_vmaddr_slide(i);
    }
  }
  return 0;
}

bool IsValidAddress(kaddr addr) {
  return addr > 0x100000000 && addr < 0x2000000000;
}

bool anti1 = false;
bool anti2 = false;
bool anti3 = false;
bool anti4 = false;
bool init1 = false;
bool init2 = false;
bool init3 = false;
bool init4 = false;
bool init5 = false;
bool giamgiat = false;

uintptr_t UE4;
kaddr module = (unsigned long)Get_module_base();

namespace Options {
int boxtype = 1;
int healthbartype = 0;
int Nationtype = 2;
int DirectionLineSize = 70;
int VehicleDirectionLineSize = 100;
int offscreen_range = 40;
int max_distance_offscreen = 400;
int playersdistancessize = 600;
bool esp_Outline = true;
int distance_Radar = 150;
} // namespace Options

enum EAimTarget { Head = 0, Chest = 1 };

enum EAimTrigger { None = 0, Shooting = 1, Scoping = 2, Both = 3, Any = 4 };

long l1 = 0xFF544;
long l2 = 0xFFFFF;
int stack_20;
NSString *val_1;
NSString *val_x2;
int sort = 1, sort_1 = 3;
long RAMADDRESS = 0x4332443;
bool stack_193 = NO;
using namespace std;
using namespace SDK;

struct sConfig {
  struct sESPMenu {
    bool Enemies;
    bool Line;
    bool Box;
    bool Skeleton;
    bool Health;
    bool Name;
    bool Distance;
    bool TeamID;
    bool State;
    bool Weapon;
    bool Alert;
    bool HideBot;
    bool GrenadeWarning;
    float HealthColor[4] = {1.0f, 0.0f, 0.0f, 1.0f};
    float HealthColorHidden[4] = {0.0f, 1.0f, 0.0f, 1.0f};
  };
  sESPMenu ESPMenu{false};
};
sConfig Config{false};

struct JsonPreferences {

  int xsuit = 0;
  int skinm4 = 0;
  int skinakm = 0;
  int para = 0;
  int bag = 0;
  int helmet = 0;
  bool CoupeRB = true;
  bool Dacia = true;
  bool UAZ = true;
  bool MiniBus = true;
  bool BigFoot = true;
  bool Boat = true;
  bool Mirado = true;
  bool Buggy = true;
  bool OMirado = true;
  bool Moto = true;
  bool Emote = true;
  bool Helmett = true;
  bool Bagg = true;
  bool Face = true;
  bool Outfit = true;
  bool Parachute = true;
  bool M416 = true;
  bool AKM = true;
  bool SCARL = true;
  bool M762 = true;
  bool AWM = true;
  bool KAR98 = true;
  bool M24 = true;
  bool M16 = true;
  bool M249 = true;
  bool DP28 = true;
  bool GROZA = true;
  bool AUG = true;
  bool PAN = true;
  bool UZI = true;
  bool UMP = true;
  bool TOMMY = true;
  bool BIZON = true;
  bool ACE32 = true;
  bool VECTOR = true;

  struct sConfig {
    struct sAimMenu {
      bool AimBot;
      bool IgnoreKnocked;
      bool IgnoreBot;
      bool VisCheck;
      bool Prediction;
      bool InstantHit;
      bool Recoil;
      float RecoilRate = 1.0f;
      float Fov = 100;
    };
    sAimMenu SilentAim{false};

    struct sModSkin {
      bool Enable = 0;
      bool HitEffect = 0;
      bool KillMessage = 0;
      bool DeadBox = 0;
      int XSuits = 0;
      int AKM = 0;
      int M16A4 = 0;
      int Scar = 0;
      int M416 = 0;
      int Groza = 0;
      int AUG = 0;
      int QBZ = 0;
      int M762 = 0;
      int ACE32 = 0;
      int Parachute = 0;
      int UZI = 0;
      int UMP = 0;
      int Vector = 0;
      int Thompson = 0;
      int Bizon = 0;
      int K98 = 0;
      int M24 = 0;
      int AWM = 0;
      int DP28 = 0;
      int M249 = 0;
      int Pan = 0;
      int Moto = 0;
      int CoupeRP = 0;
      int UAZ = 0;
      int Dacia = 0;
      int Bigfoot = 0;
      int Mirado = 0;
      int OMirado = 0;
      int Buggy = 0;
      int MiniBus = 0;
      int Boat = 0;
    };
    sModSkin Skin{false};
  };
  sConfig Config{false};

} preferences;
static int helmett3 = 1;
static int bag3 = 1;
bool ModSkinn = false;
bool KillMessage = false;
bool DeadBox = false;
int sEmote1 = 2200101;
int sEmote2 = 2200201;
int sEmote3 = 2200301;
int ModEmote1 = 0;
namespace Active {
inline int SkinCarDefault = 0;
inline int SkinCarMod = 0;
inline int SkinCarNew = 0;
} // namespace Active
UISlider *Auto1;
UISlider *Auto1Interval;
UISlider *sliderrr;
extern float TurnRate;
extern float NoScopeAimDisSliderVal;
extern float HiddenFOVSliderVal;
extern float NoScopeFOVSliderVal;

UISlider *aimspeed;
CGSize AutoFireCircelSize;
bool IsAirDrop = false;
int Interval = 1;
int counter;
int iAwareTexSiz = 20;
bool iAwareText = true;
int EspTextSiz = 9;
float EspBoxThik = 1.5f;
float EspSktonThik = 1.5f;
float IsfovSlider = 150.0f;
float AimSmooth = 5.0f;
float EspDistance = 250.0f;
bool AimTouch = false;
bool antibypass = false;
float AimBotDistance = 20.0f;
float alphawarring = 120.0f;

int boxtype = 1;
int healthbartype = 0;
int Nationtype = 2;
int DirectionLineSize = 70;
int VehicleDirectionLineSize = 100;
int offscreen_range = 40;
int max_distance_offscreen = 400;
int playersdistancessize = 600;
bool esp_Outline = true;
int distance_Radar = 150;

uintptr_t ProcessEvent_Offset, AimBullet_Offset, AimBullet_Offset2,
    SetControlRotation_Offset;
#define SLEEP_TIME 1000LL / 60LL
#define TORAD(x) ((x) * (M_PI / 180.f))
int g_screenWidth;
int g_screenHeight;
int screenWidth;
int screenHeight;
int screenDensity = 0;
int getEspFramerate;
int SCOLOR;
int scc;

char extra[30];
float density = -1;
float gDistance;
int localFiring{0};
BOOL kaiguan1 = NO;
BOOL kaiguan2 = NO;
BOOL kaiguan3 = NO;
BOOL kaiguan4 = NO;
#define PI 3.14159265358979323846
#define __fastcall
bool ARWP = false;
bool SMGWP = false;
bool SNPWP = false;
bool otherWP = false;
bool AmmoWP = false;
bool LIGHTMW = false;
bool SHOTGUNWP = false;
bool scopewp = false;
bool POSTOLWP = false;
bool ARMORWP = false;

bool IsRecoilComparison = false;

static int loaixe = 0;
static int xedacia = 0;
bool modxe = false;
bool tamnho = false;
bool effectm44 = false;
float dorong = 88.0f;

float aimspeedsl() {
  float val1 = 20;
  return val1;
}
int aimpos() {
  float speedVal = 25;
  return speedVal;
}
int autodiss() { return Auto1.value; }

NSString *resultx;
@implementation metalbiew
INI *config;
bool MenDeal;

- (MTKView *)mtkView {
  return (MTKView *)self.view;
}

- (void)loadView {
  self.view =
      [[MTKView alloc] initWithFrame:CGRectMake(10, 10, kWidth, kHeight)];
}

- (void)viewDidLoad {

  [super viewDidLoad];

  self.mtkView.device = self.device;
  self.mtkView.delegate = self;
  self.mtkView.clearColor = MTLClearColorMake(0, 0, 0, 0);
  self.mtkView.backgroundColor = [UIColor colorWithRed:0
                                                 green:0
                                                  blue:0
                                                 alpha:0];
  self.mtkView.clipsToBounds = YES;
}

id<MTLTexture> CreateTextureFromMemory(id<MTLDevice> device, const void *data,
                                       size_t dataSize) {
  if (!data || dataSize <= 0)
    return nil;

  // 1. Chuyá»n máº£ng byte raw thÃ nh NSData
  NSData *nsData = [NSData dataWithBytes:data length:dataSize];
  if (!nsData)
    return nil;

  // 2. Sá»­ dá»¥ng MTKTextureLoader Äá» giáº£i mÃ£ áº£nh (PNG/JPG...)
  MTKTextureLoader *loader = [[MTKTextureLoader alloc] initWithDevice:device];

  NSError *error = nil;
  // TÃ¹y chá»n: SRGB = false Äá» giá»¯ ÄÃºng mÃ u gá»c
  NSDictionary *options = @{MTKTextureLoaderOptionSRGB : @(NO)};

  id<MTLTexture> texture = [loader newTextureWithData:nsData
                                              options:options
                                                error:&error];

  if (error) {
    NSLog(@"[Lá»i] KhÃ´ng thá» load áº£nh: %@", error.localizedDescription);
    return nil;
  }

  return texture;
}

- (instancetype)initWithNibName:(nullable NSString *)nibNameOrNil
                         bundle:(nullable NSBundle *)nibBundleOrNil {

  self = [super initWithNibName:nibNameOrNil bundle:nibBundleOrNil];
  NSString *documentsDirectory =
      [NSHomeDirectory() stringByAppendingPathComponent:@"Documents"];

  NSFileManager *fileManager = [NSFileManager defaultManager];

  NSString *filePath =
      [documentsDirectory stringByAppendingPathComponent:@"ENGINE.ini"];

  if (![fileManager fileExistsAtPath:filePath]) {

    [fileManager createFileAtPath:filePath
                         contents:[NSData data]
                       attributes:nil];
  }

  config = ini_load((char *)filePath.UTF8String);
  _device = MTLCreateSystemDefaultDevice();
  _commandQueue = [_device newCommandQueue];
  if (!self.device)
    abort();

  IMGUI_CHECKVERSION();
  ImGui::CreateContext();
  ImGuiIO &io = ImGui::GetIO();
  (void)io;

  ImGui::StyleColorsDark();

  // âââââââââââââââââââââââââââââââââââââââââââââââââââ
  //    NEON CYBER DARK THEME
  // âââââââââââââââââââââââââââââââââââââââââââââââââââ
  ImGuiStyle &style = ImGui::GetStyle();

  // --- Geometry ---
  style.WindowRounding    = 6.0f;
  style.ChildRounding     = 4.0f;
  style.FrameRounding     = 4.0f;
  style.PopupRounding     = 4.0f;
  style.ScrollbarRounding = 4.0f;
  style.GrabRounding      = 3.0f;
  style.TabRounding       = 4.0f;

  style.WindowPadding     = ImVec2(10.0f, 8.0f);
  style.FramePadding      = ImVec2(6.0f, 3.0f);
  style.ItemSpacing       = ImVec2(8.0f, 5.0f);
  style.ItemInnerSpacing  = ImVec2(5.0f, 4.0f);
  style.ScrollbarSize     = 10.0f;
  style.GrabMinSize       = 8.0f;
  style.WindowBorderSize  = 1.0f;
  style.FrameBorderSize   = 0.0f;

  // --- Color Palette (Neon Cyan / Deep Navy) ---
  ImVec4 *c = style.Colors;

  c[ImGuiCol_WindowBg]          = ImVec4(0.04f, 0.05f, 0.09f, 0.97f);
  c[ImGuiCol_ChildBg]           = ImVec4(0.06f, 0.07f, 0.13f, 0.80f);
  c[ImGuiCol_PopupBg]           = ImVec4(0.04f, 0.05f, 0.09f, 0.97f);

  c[ImGuiCol_Border]            = ImVec4(0.00f, 0.80f, 0.90f, 0.25f);
  c[ImGuiCol_BorderShadow]      = ImVec4(0.00f, 0.00f, 0.00f, 0.00f);

  c[ImGuiCol_FrameBg]           = ImVec4(0.08f, 0.10f, 0.18f, 1.00f);
  c[ImGuiCol_FrameBgHovered]    = ImVec4(0.10f, 0.14f, 0.26f, 1.00f);
  c[ImGuiCol_FrameBgActive]     = ImVec4(0.00f, 0.70f, 0.85f, 0.30f);

  c[ImGuiCol_TitleBg]           = ImVec4(0.03f, 0.04f, 0.08f, 1.00f);
  c[ImGuiCol_TitleBgActive]     = ImVec4(0.00f, 0.55f, 0.70f, 1.00f);
  c[ImGuiCol_TitleBgCollapsed]  = ImVec4(0.03f, 0.04f, 0.08f, 0.75f);

  c[ImGuiCol_MenuBarBg]         = ImVec4(0.03f, 0.04f, 0.08f, 1.00f);

  c[ImGuiCol_ScrollbarBg]       = ImVec4(0.03f, 0.04f, 0.08f, 0.60f);
  c[ImGuiCol_ScrollbarGrab]     = ImVec4(0.00f, 0.65f, 0.80f, 0.60f);
  c[ImGuiCol_ScrollbarGrabHovered] = ImVec4(0.00f, 0.80f, 0.95f, 0.80f);
  c[ImGuiCol_ScrollbarGrabActive]  = ImVec4(0.00f, 0.90f, 1.00f, 1.00f);

  c[ImGuiCol_CheckMark]         = ImVec4(0.00f, 0.95f, 1.00f, 1.00f);
  c[ImGuiCol_SliderGrab]        = ImVec4(0.00f, 0.80f, 0.95f, 0.90f);
  c[ImGuiCol_SliderGrabActive]  = ImVec4(0.00f, 1.00f, 1.00f, 1.00f);

  c[ImGuiCol_Button]            = ImVec4(0.06f, 0.30f, 0.40f, 0.90f);
  c[ImGuiCol_ButtonHovered]     = ImVec4(0.00f, 0.70f, 0.85f, 1.00f);
  c[ImGuiCol_ButtonActive]      = ImVec4(0.00f, 0.90f, 1.00f, 1.00f);

  c[ImGuiCol_Header]            = ImVec4(0.00f, 0.55f, 0.70f, 0.40f);
  c[ImGuiCol_HeaderHovered]     = ImVec4(0.00f, 0.70f, 0.85f, 0.65f);
  c[ImGuiCol_HeaderActive]      = ImVec4(0.00f, 0.80f, 0.95f, 1.00f);

  c[ImGuiCol_Separator]         = ImVec4(0.00f, 0.60f, 0.80f, 0.35f);
  c[ImGuiCol_SeparatorHovered]  = ImVec4(0.00f, 0.80f, 0.95f, 0.70f);
  c[ImGuiCol_SeparatorActive]   = ImVec4(0.00f, 0.90f, 1.00f, 1.00f);

  c[ImGuiCol_ResizeGrip]        = ImVec4(0.00f, 0.60f, 0.80f, 0.25f);
  c[ImGuiCol_ResizeGripHovered] = ImVec4(0.00f, 0.80f, 0.95f, 0.65f);
  c[ImGuiCol_ResizeGripActive]  = ImVec4(0.00f, 0.90f, 1.00f, 1.00f);

  c[ImGuiCol_Tab]               = ImVec4(0.05f, 0.14f, 0.22f, 1.00f);
  c[ImGuiCol_TabHovered]        = ImVec4(0.00f, 0.65f, 0.80f, 0.90f);
  c[ImGuiCol_TabActive]         = ImVec4(0.00f, 0.55f, 0.70f, 1.00f);
  c[ImGuiCol_TabUnfocused]      = ImVec4(0.04f, 0.08f, 0.14f, 1.00f);
  c[ImGuiCol_TabUnfocusedActive]= ImVec4(0.05f, 0.22f, 0.30f, 1.00f);

  c[ImGuiCol_PlotLines]         = ImVec4(0.00f, 0.90f, 1.00f, 1.00f);
  c[ImGuiCol_PlotLinesHovered]  = ImVec4(0.40f, 1.00f, 1.00f, 1.00f);
  c[ImGuiCol_PlotHistogram]     = ImVec4(0.00f, 0.75f, 0.90f, 1.00f);
  c[ImGuiCol_PlotHistogramHovered] = ImVec4(0.00f, 0.95f, 1.00f, 1.00f);

  c[ImGuiCol_TextSelectedBg]    = ImVec4(0.00f, 0.65f, 0.80f, 0.35f);
  c[ImGuiCol_DragDropTarget]    = ImVec4(0.00f, 0.95f, 1.00f, 0.90f);
  c[ImGuiCol_NavHighlight]      = ImVec4(0.00f, 0.80f, 0.95f, 1.00f);
  c[ImGuiCol_NavWindowingHighlight] = ImVec4(0.00f, 0.80f, 0.95f, 0.70f);
  c[ImGuiCol_NavWindowingDimBg] = ImVec4(0.04f, 0.04f, 0.08f, 0.20f);
  c[ImGuiCol_ModalWindowDimBg]  = ImVec4(0.04f, 0.04f, 0.08f, 0.50f);

  ImFontConfig font_cfg;
  font_cfg.FontDataOwnedByAtlas = false;
  NSString *FontPath = @"/System/Library/Fonts/Core/AvenirNext.ttc";
  io.ConfigWindowsMoveFromTitleBarOnly = true;
  io.Fonts->AddFontFromFileTTF(FontPath.UTF8String, 15.0f, &font_cfg,
                               io.Fonts->GetGlyphRangesVietnamese());

  ImGui::MergeIconsWithLatestFont(17.f, false);
  ImGui_ImplMetal_Init(_device);

  return self;
}

ImVec4 to_vec4(float r, float g, float b, float a) {
  return ImVec4(r / 255.0, g / 255.0, b / 255.0, a / 255.0);
}
static auto start = std::chrono::steady_clock::now();
static auto noww = std::chrono::high_resolution_clock::now();
auto elapsedd =
    std::chrono::duration_cast<std::chrono::milliseconds>(noww - start).count();
namespace Settings {
static int Tab = 1;
}
namespace Setting {
static int Tabs = 1;
}
#pragma once

#pragma once

int newUAZID = 0, lastUAZID = 0;
int newDaciaID = 0, lastDaciaID = 0;
int newCoupeID = 0, lastCoupeID = 0;
struct snew_Skin {
	
int XSuits = 403003;
int XSuits1 = 40604002;

int XHat = 40604001;
int XPant = 404026;
int XShoe = 405000;

int Hair = 40601002;
int Hair1= 401993;
int Set = 0;
int P90 = 102105;
int Pants = 404026;
int Shirt = 403003;
int Balo1 = 501001;
int Balo2 = 501002;
int Balo3 = 501003;
int Balo4 = 501004;
int Balo5 = 501005;
int Balo6 = 501006;
int Helmet1 = 502001;
int Helmet2 = 502002;
int Helmet3 = 502003;
int Helmet4 = 502004;
int Helmet5 = 502005;
int Helmet6 = 502114;
int Helmet7 = 502115;
int Helmet8 = 502116;
int Parachute = 703001;
int AKM = 101001;
int AKM_Mag = 291001;
int M16A4 = 101002;
int M16A4_Stock = 205007;
int M16A4_Mag = 291002;
int Scar = 101003;
int Scar_Mag = 291003;
int Pan = 108004;
int M416_1 = 101004;
int M416_2 = 291004;
int M416_3 = 203008;
int M416_4 = 205005;
int M416_flash = 201010;
int M416_compe = 201009;
int M416_silent = 201011;
int M416_reddot = 203001;
int M416_holo = 203001;
int M416_x2 = 203003;
int M416_x3 = 203014;
int M416_x4 = 203004;
int M416_x6 = 203015;
int M416_quickMag = 204012;
int M416_extendedMag = 204011;
int M416_quickNextended = 204013;
int M416_stock = 205002;
int M416_verical = 203015;
int M416_angle = 202001;
int M416_lightgrip = 202004;
int M416_pink = 202005;
int M416_lazer = 202007;
int M416_thumb = 202006;
int Groza = 101005;
int QBZ = 101007;
int AUG = 101006;
int M762 = 101008;
int M762_Mag = 291008;
int ACE32 = 101102;
int Honey = 101012;
int UZI = 102001;
int UMP = 102002;
int Vector = 102003;
int Thompson = 102004;
int Bizon = 102005;
int K98 = 103001;
int M24 = 103002;
int AWM = 103003;
int AMR = 103012;
int VSS = 103005;
int SKS = 103004;
int Mini14 = 103006;
int MK14 = 103007;
int SLR = 103009;
int S1897 = 104002;
int DP28 = 105002;
int M249 = 105001;
int MG3 = 105010;
int Skorpion = 106008;
int Moto = 1901001;
int CoupeRP = 1961001;
int Dacia = 1903001;
int UAZ = 1908001;
int Bigfoot = 1953001;
int Mirado = 1914004;
int OMirado = 1915001;
int Buggy = 1907001;
int MiniBus = 1904001;
int Boat = 1911001;
int M249s = 205009;
};

inline snew_Skin new_Skin;
std::chrono::steady_clock::time_point lastWeaponChangeTime;

static int PreviousSuit = -1;
static int PreviousHat = 0;
static int PreviousPant = 0;
static int PreviousShoe = 0;
static int PreviousPan = 0;
void updateSkin() {
    // ===================== PAN =====================
    switch (preferences.Config.Skin.Pan) {
        case 0: new_Skin.Pan = 108004; break;
        case 1: new_Skin.Pan = 1108004125; break;
        case 2: new_Skin.Pan = 1108004145; break;
        case 3: new_Skin.Pan = 1108004160; break;
        case 4: new_Skin.Pan = 1108004283; break;
        case 5: new_Skin.Pan = 1108004337; break;
        case 6: new_Skin.Pan = 1108004356; break;
        case 7: new_Skin.Pan = 1108004365; break;
        case 8: new_Skin.Pan = 1108004054; break;
        case 9: new_Skin.Pan = 1108004027; break;
        default: new_Skin.Pan = 0; break;
    }

    // ===================== XSuits =====================
    if (preferences.Config.Skin.XSuits != PreviousSuit) {
        new_Skin.XHat   = 0;
        new_Skin.XSuits = 0;
        new_Skin.XSuits1 = 0;
        new_Skin.XPant  = 0;
        new_Skin.XShoe  = 0;

        PreviousSuit = preferences.Config.Skin.XSuits;
    }

    switch (preferences.Config.Skin.XSuits) {
        case 0:
            new_Skin.XSuits = 403003;
            new_Skin.XSuits1 = 40604002;
            new_Skin.XHat = 40604001;
            new_Skin.XPant = 404026;
            new_Skin.XShoe = 405000;
            break;
        case 1:
            new_Skin.XSuits = 1405628;
            new_Skin.XSuits1 = 1402578;
            break;
        case 2:
            new_Skin.XSuits = 1405870;
            new_Skin.XSuits1 = 1403257;
            break;
        case 3:
            new_Skin.XSuits = 1405983;
            new_Skin.XSuits1 = 1402874;
            break;
        case 4:
            new_Skin.XSuits = 1406152;
            break;
        case 5:
            new_Skin.XSuits = 1406311;
            new_Skin.XSuits1 = 1410011;
            break;
        case 6:
            new_Skin.XSuits = 1407512;
            new_Skin.XSuits1 = 1410131;
            break;
        case 7:
            new_Skin.XSuits = 1406638;
            new_Skin.XSuits1 = 1410242;
            break;
        case 8:
            new_Skin.XSuits = 1406872;
            new_Skin.XSuits1 = 402133;
            break;
        case 9:
            new_Skin.XSuits = 1406971;
            new_Skin.XSuits1 = 402147;
            break;
        case 10:
            new_Skin.XSuits = 1407103;
            new_Skin.XSuits1 = 40604002;
            break;
        case 11: new_Skin.XSuits = 1400117; break;
        case 12: new_Skin.XSuits = 1405207; break;
        case 13: new_Skin.XSuits = 1405623; break;
        case 14: new_Skin.XSuits = 1400687; break;
        case 15: new_Skin.XSuits = 1406891; break;
        case 16: new_Skin.XSuits = 1405160; break;
        case 17: new_Skin.XSuits = 1405161; break;
        case 18:
            new_Skin.XSuits = 1405132;
            new_Skin.XSuits1 = 1402120;
            break;
        case 19: new_Skin.XSuits = 1405325; break;
        case 20: new_Skin.XSuits = 1405324; break;
        case 21: new_Skin.XSuits = 1405092; break;
        case 22: new_Skin.XSuits = 1400288; break;
        case 23: new_Skin.XSuits = 1407276; break;
        case 24: new_Skin.XSuits = 1405434; break;
        case 25: new_Skin.XSuits = 1405384; break;
        case 26: new_Skin.XSuits = 1407572; break;
        case 27: new_Skin.XSuits = 1407558; break;
        case 28: new_Skin.XSuits = 1406398; break;
        case 29:
            new_Skin.XHat  = 1410085;
            new_Skin.XSuits = 1404049;
            new_Skin.XPant = 1404050;
            new_Skin.XShoe = 1404051;
            break;
        case 30:
            new_Skin.XSuits = 1400569;
            new_Skin.XPant = 1400650;
            new_Skin.XShoe = 1400651;
            break;
        case 31:
            new_Skin.XHat  = 1400426;
            new_Skin.XSuits = 1400324;
            new_Skin.XPant = 1404268;
            new_Skin.XShoe = 1400651;
            break;
        case 32:
            new_Skin.XHat  = 1402218;
            new_Skin.XSuits = 1404053;
            new_Skin.XPant = 1404167;
            new_Skin.XShoe = 1404192;
            break;
        case 33:
            new_Skin.XHat  = 1402065;
            new_Skin.XSuits = 403184;
            new_Skin.XPant = 1404191;
            new_Skin.XShoe = 1404293;
            break;
        case 34: new_Skin.XSuits = 1405528; break;
        case 35: new_Skin.XSuits = 1405118; break;
        case 36: new_Skin.XSuits = 1405228; break;
        case 37: new_Skin.XSuits = 1407277; break;
        case 38: new_Skin.XSuits = 1407618; break;
        default: break;
    }
	
if (preferences.Config.Skin.AKM == 0) {
new_Skin.AKM = 101001;
new_Skin.AKM_Mag = 205005;
}
if (preferences.Config.Skin.AKM == 1) {
new_Skin.AKM = 1101001089;
new_Skin.AKM_Mag = 1010010891;
}
if (preferences.Config.Skin.AKM == 2) {
new_Skin.AKM = 1101001042;
new_Skin.AKM_Mag = 1101001042;
}
if (preferences.Config.Skin.AKM == 3) {
new_Skin.AKM = 1101001062;
new_Skin.AKM_Mag = 101001062;
}
if (preferences.Config.Skin.AKM == 4) {
new_Skin.AKM = 1101001068;
new_Skin.AKM_Mag = 101001068;
}
if (preferences.Config.Skin.AKM == 5) {
new_Skin.AKM = 1101001103;
new_Skin.AKM_Mag = 1010011031;
}
if (preferences.Config.Skin.AKM == 6) {
new_Skin.AKM = 1101001116;
new_Skin.AKM_Mag = 1010011161;
}
if (preferences.Config.Skin.AKM == 7) {
new_Skin.AKM = 1101001128;
new_Skin.AKM_Mag = 1010011281;
}
if (preferences.Config.Skin.AKM == 8) {
new_Skin.AKM = 1101001143;
new_Skin.AKM_Mag = 1010011431;
}
if (preferences.Config.Skin.AKM == 9) {
new_Skin.AKM = 1101001154;
new_Skin.AKM_Mag = 1010011541;
}
if (preferences.Config.Skin.AKM == 10) {
new_Skin.AKM = 1101001174;
new_Skin.AKM_Mag = 1010011741;
}
if (preferences.Config.Skin.AKM == 11) {
new_Skin.AKM = 1101001213;
new_Skin.AKM_Mag = 1010012131;
}
if (preferences.Config.Skin.AKM == 12) {
new_Skin.AKM = 1101001231;
new_Skin.AKM_Mag = 1010012311;
}
if (preferences.Config.Skin.AKM == 13) {
new_Skin.AKM = 1101001242;
new_Skin.AKM_Mag = 1010012421;
}
if (preferences.Config.Skin.AKM == 14) {
new_Skin.AKM = 1101001249;
new_Skin.AKM_Mag = 1101001249;
}
if (preferences.Config.Skin.AKM == 15) {
new_Skin.AKM = 1101001256;
new_Skin.AKM_Mag = 1101001256;
}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

if (preferences.Config.Skin.M16A4 == 0) {
new_Skin.M16A4 = 101002;
new_Skin.M16A4_Stock = 205007;
new_Skin.M16A4_Mag = 291002;
}
if (preferences.Config.Skin.M16A4 == 1) {
new_Skin.M16A4 = 1101002029;
new_Skin.M16A4_Stock = 1010020292;
new_Skin.M16A4_Mag = 1010020291;
}
if (preferences.Config.Skin.M16A4 == 2) {
new_Skin.M16A4 = 1101002056;
new_Skin.M16A4_Stock = 1010020562;
new_Skin.M16A4_Mag = 1010020561;
}
if (preferences.Config.Skin.M16A4 == 3) {
new_Skin.M16A4 = 1101002068;
new_Skin.M16A4_Stock = 1010020682;
new_Skin.M16A4_Mag = 1010020681;
}
if (preferences.Config.Skin.M16A4 == 4) {
new_Skin.M16A4 = 1101002081;
new_Skin.M16A4_Stock = 1010020812;
new_Skin.M16A4_Mag = 1010020811;
}
if (preferences.Config.Skin.M16A4 == 5) {
new_Skin.M16A4 = 1101002103;
new_Skin.M16A4_Stock = 1010021032;
new_Skin.M16A4_Mag = 1010021031;
}
if (preferences.Config.Skin.M16A4 == 6) {
new_Skin.M16A4 = 1101002117;
new_Skin.M16A4_Stock = 1010021172;
new_Skin.M16A4_Mag = 1010021171;
new_Skin.M16A4_Mag = 1010021171;
}

////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

if (preferences.Config.Skin.Scar == 0) {
new_Skin.Scar = 101003;
new_Skin.Scar_Mag = 291003;
}
if (preferences.Config.Skin.Scar == 1) {
new_Skin.Scar = 1101003057;
new_Skin.Scar_Mag = 1010030571;
}
if (preferences.Config.Skin.Scar == 2) {
new_Skin.Scar = 1101003070;
new_Skin.Scar_Mag = 1010030701;
}
if (preferences.Config.Skin.Scar == 3) {
new_Skin.Scar = 1101003080;
new_Skin.Scar_Mag = 1010030801;
}
if (preferences.Config.Skin.Scar == 4) {
new_Skin.Scar = 1101003119;
new_Skin.Scar_Mag = 1010031191;
}
if (preferences.Config.Skin.Scar == 5) {
new_Skin.Scar = 1101003146;
new_Skin.Scar_Mag = 1010031461;
}
if (preferences.Config.Skin.Scar == 6) {
new_Skin.Scar = 1101003167;
new_Skin.Scar_Mag = 1010031671;
}
if (preferences.Config.Skin.Scar == 7) {
new_Skin.Scar = 1101003181;
new_Skin.Scar_Mag = 1010031811;
}
if (preferences.Config.Skin.Scar == 8) {
new_Skin.Scar = 1101003195;
new_Skin.Scar_Mag = 1010031951;
}

if (preferences.Config.Skin.Scar == 9) {
new_Skin.Scar = 1101003219;
new_Skin.Scar_Mag = 1010031951;
}

////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
if (preferences.Config.Skin.M416 == 0) {
new_Skin.M416_1 = 101004;
new_Skin.M416_2 = 291004;
new_Skin.M416_3 = 203008;
new_Skin.M416_4 = 205005;
new_Skin.M416_flash = 201010;
new_Skin.M416_compe = 201009;
new_Skin.M416_silent = 201011;
new_Skin.M416_reddot = 203001;
new_Skin.M416_holo = 203002;
new_Skin.M416_x2 = 203003;
new_Skin.M416_x3 = 203014;
new_Skin.M416_x4 = 203004;
new_Skin.M416_x6 = 203015;
new_Skin.M416_quickMag = 204012;
new_Skin.M416_extendedMag = 204011;
new_Skin.M416_quickNextended = 204013;
new_Skin.M416_stock = 205002;
new_Skin.M416_verical = 202002;
new_Skin.M416_angle = 202001;
new_Skin.M416_lightgrip = 202004;
new_Skin.M416_pink = 202005;
new_Skin.M416_lazer = 203015;
new_Skin.M416_thumb = 202006;
}
if (preferences.Config.Skin.M416 == 1) {
new_Skin.M416_1 = 1101004046;
new_Skin.M416_2 = 1010040461;
new_Skin.M416_3 = 1010040462;
new_Skin.M416_4 = 1010040463;
new_Skin.M416_flash = 1010040474;
new_Skin.M416_compe = 1010040475;
new_Skin.M416_silent = 1010040476;
new_Skin.M416_reddot = 1010040470;
new_Skin.M416_holo = 1010040469;
new_Skin.M416_x2 = 1010040468;
new_Skin.M416_x3 = 1010040467;
new_Skin.M416_x4 = 1010040466;
new_Skin.M416_x6 = 1010040481;
new_Skin.M416_quickMag = 1010040471;
new_Skin.M416_extendedMag = 1010040472;
new_Skin.M416_quickNextended = 1010040473;
new_Skin.M416_stock = 1010040480;
new_Skin.M416_verical = 1010040479;
new_Skin.M416_thumb = 1010040478;
new_Skin.M416_angle = 1010040477;
new_Skin.M416_lightgrip = 1010040482;
new_Skin.M416_pink = 1010040483;
new_Skin.M416_lazer = 1010040484;
}
if (preferences.Config.Skin.M416 == 2) {
new_Skin.M416_1 = 1101004062;
new_Skin.M416_2 = 1010040611;
new_Skin.M416_3 = 1010040612;
new_Skin.M416_4 = 1010040613;
new_Skin.M416_flash = 201010;
new_Skin.M416_compe = 201009;
new_Skin.M416_silent = 201011;
new_Skin.M416_reddot = 203001;
new_Skin.M416_holo = 203002;
new_Skin.M416_x2 = 203003;
new_Skin.M416_x3 = 203014;
new_Skin.M416_x4 = 203004;
new_Skin.M416_x6 = 203015;
new_Skin.M416_quickMag = 204012;
new_Skin.M416_extendedMag = 204011;
new_Skin.M416_quickNextended = 204013;
new_Skin.M416_stock = 205002;
new_Skin.M416_verical = 203015;
new_Skin.M416_angle = 202001;
new_Skin.M416_lightgrip = 202004;
new_Skin.M416_pink = 202005;
new_Skin.M416_lazer = 203015;
new_Skin.M416_thumb = 202006;
}
if (preferences.Config.Skin.M416 == 3) {
new_Skin.M416_1 = 1101004078;
new_Skin.M416_2 = 1010040781;
new_Skin.M416_3 = 1010040782;
new_Skin.M416_4 = 1010040783;
new_Skin.M416_flash = 201010;
new_Skin.M416_compe = 201009;
new_Skin.M416_silent = 201011;
new_Skin.M416_reddot = 203001;
new_Skin.M416_holo = 203002;
new_Skin.M416_x2 = 203003;
new_Skin.M416_x3 = 203014;
new_Skin.M416_x4 = 203004;
new_Skin.M416_x6 = 203015;
new_Skin.M416_quickMag = 204012;
new_Skin.M416_extendedMag = 204011;
new_Skin.M416_quickNextended = 204013;
new_Skin.M416_stock = 205002;
new_Skin.M416_verical = 203015;
new_Skin.M416_angle = 202001;
new_Skin.M416_lightgrip = 202004;
new_Skin.M416_pink = 202005;
new_Skin.M416_lazer = 203015;
new_Skin.M416_thumb = 202006;
}
if (preferences.Config.Skin.M416 == 4) {
new_Skin.M416_1 = 1101004086;
new_Skin.M416_2 = 1010040861;
new_Skin.M416_3 = 1010040862;
new_Skin.M416_4 = 1010040863;
new_Skin.M416_flash = 201010;
new_Skin.M416_compe = 201009;
new_Skin.M416_silent = 201011;
new_Skin.M416_reddot = 203001;
new_Skin.M416_holo = 203002;
new_Skin.M416_x2 = 203003;
new_Skin.M416_x3 = 203014;
new_Skin.M416_x4 = 203004;
new_Skin.M416_x6 = 203015;
new_Skin.M416_quickMag = 204012;
new_Skin.M416_extendedMag = 204011;
new_Skin.M416_quickNextended = 204013;
new_Skin.M416_stock = 205002;
new_Skin.M416_verical = 203015;
new_Skin.M416_angle = 202001;
new_Skin.M416_lightgrip = 202004;
new_Skin.M416_pink = 202005;
new_Skin.M416_lazer = 203015;
new_Skin.M416_thumb = 202006;
}
if (preferences.Config.Skin.M416 == 5) {
new_Skin.M416_1 = 1101004098;
new_Skin.M416_2 = 1010040981;
new_Skin.M416_3 = 1010040982;
new_Skin.M416_4 = 1010040983;
new_Skin.M416_flash = 201010;
new_Skin.M416_compe = 201009;
new_Skin.M416_silent = 201011;
new_Skin.M416_reddot = 203001;
new_Skin.M416_holo = 203002;
new_Skin.M416_x2 = 203003;
new_Skin.M416_x3 = 203014;
new_Skin.M416_x4 = 203004;
new_Skin.M416_x6 = 203015;
new_Skin.M416_quickMag = 204012;
new_Skin.M416_extendedMag = 204011;
new_Skin.M416_quickNextended = 204013;
new_Skin.M416_stock = 205002;
new_Skin.M416_verical = 203015;
new_Skin.M416_angle = 202001;
new_Skin.M416_lightgrip = 202004;
new_Skin.M416_pink = 202005;
new_Skin.M416_lazer = 203015;
new_Skin.M416_thumb = 202006;
}
if (preferences.Config.Skin.M416 == 6) {
new_Skin.M416_1 = 1101004138;
new_Skin.M416_2 = 1010041381;
new_Skin.M416_3 = 1010041382;
new_Skin.M416_4 = 1010041383;
new_Skin.M416_flash = 1010041136;
new_Skin.M416_compe = 1010041137;
new_Skin.M416_silent = 1010041138;
new_Skin.M416_reddot = 1010041128;
new_Skin.M416_holo = 1010041127;
new_Skin.M416_x2 = 1010041126;
new_Skin.M416_x3 = 1010041125;
new_Skin.M416_x4 = 1010041124;
new_Skin.M416_x6 = 203015;
new_Skin.M416_quickMag = 1010041134;
new_Skin.M416_extendedMag = 1010041129;
new_Skin.M416_quickNextended = 1010041135;
new_Skin.M416_stock = 1010041146;
new_Skin.M416_verical = 1010041145;
new_Skin.M416_angle = 1010041139;
new_Skin.M416_lightgrip = 202004;
new_Skin.M416_pink = 202005;
new_Skin.M416_lazer = 203015;
new_Skin.M416_thumb = 202006;
}
if (preferences.Config.Skin.M416 == 7) {
new_Skin.M416_1 = 1101004163;
new_Skin.M416_2 = 1010041631;
new_Skin.M416_3 = 1010041632;
new_Skin.M416_4 = 1010041633;
new_Skin.M416_flash = 201010;
new_Skin.M416_compe = 1010041574;
new_Skin.M416_silent = 1010041575;
new_Skin.M416_reddot = 1010041566;
new_Skin.M416_holo = 1010041565;
new_Skin.M416_x2 = 1010041564;
new_Skin.M416_x3 = 1010041560;
new_Skin.M416_x4 = 1010041554;
new_Skin.M416_x6 = 203015;
new_Skin.M416_quickMag = 1010041568;
new_Skin.M416_extendedMag = 1010041569;
new_Skin.M416_quickNextended = 1010041567;
new_Skin.M416_stock = 1010041579;
new_Skin.M416_verical = 1010041578;
new_Skin.M416_angle = 1010041576;
new_Skin.M416_lightgrip = 20200400;
new_Skin.M416_pink = 202005;
new_Skin.M416_lazer = 203015;
new_Skin.M416_thumb = 1010041577;
}
if (preferences.Config.Skin.M416 == 8) {
new_Skin.M416_1 = 1101004201;
new_Skin.M416_2 = 1010042011;
new_Skin.M416_3 = 1010042012;
new_Skin.M416_4 = 1010042013;
new_Skin.M416_flash = 1010041956;
new_Skin.M416_compe = 1010041957;
new_Skin.M416_silent = 1010041958;
new_Skin.M416_reddot = 1010041948;
new_Skin.M416_holo = 1010041947;
new_Skin.M416_x2 = 1010041946;
new_Skin.M416_x3 = 1010041945;
new_Skin.M416_x4 = 1010041944;
new_Skin.M416_x6 = 1010041967;
new_Skin.M416_quickMag = 1010041949;
new_Skin.M416_extendedMag = 1010041950;
new_Skin.M416_quickNextended = 1010041955;
new_Skin.M416_stock = 1010041966;
new_Skin.M416_verical = 1010041965;
new_Skin.M416_angle = 1010041959;
new_Skin.M416_lightgrip = 202004;
new_Skin.M416_pink = 202005;
new_Skin.M416_lazer = 203015;
new_Skin.M416_thumb = 1010041960;
}
if (preferences.Config.Skin.M416 == 9) {
new_Skin.M416_1 = 1101004209;
new_Skin.M416_2 = 1010042073;
new_Skin.M416_3 = 1010042083;
new_Skin.M416_4 = 1010042093;
new_Skin.M416_flash = 20101000;
new_Skin.M416_compe = 1010042037;
new_Skin.M416_silent = 1010042039;
new_Skin.M416_reddot = 1010042029;
new_Skin.M416_holo = 1010042028;
new_Skin.M416_x2 = 1010042027;
new_Skin.M416_x3 = 1010042026;
new_Skin.M416_x4 = 1010042025;
new_Skin.M416_x6 = 1010042024;
new_Skin.M416_quickMag = 1010042034;
new_Skin.M416_extendedMag = 1010042035;
new_Skin.M416_quickNextended = 1010042036;
new_Skin.M416_stock = 1010042047;
new_Skin.M416_verical = 1010042046;
new_Skin.M416_angle = 1010042044;
new_Skin.M416_lightgrip = 202004;
new_Skin.M416_pink = 202005;
new_Skin.M416_lazer = 203015;
new_Skin.M416_thumb = 202006;
}
if (preferences.Config.Skin.M416 == 10) {
new_Skin.M416_1 = 1101004236;
new_Skin.M416_2 = 1010042224;
new_Skin.M416_3 = 1010042225;
new_Skin.M416_4 = 1010042226;
new_Skin.M416_flash = 1010042238;
new_Skin.M416_compe = 1010042237;
new_Skin.M416_silent = 1010042239;
new_Skin.M416_reddot = 1010042233;
new_Skin.M416_holo = 1010042232;
new_Skin.M416_x2 = 1010042231;
new_Skin.M416_x3 = 1010042219;
new_Skin.M416_x4 = 1010042218;
new_Skin.M416_x6 = 1010042217;
new_Skin.M416_quickMag = 1010042235;
new_Skin.M416_extendedMag = 1010042234;
new_Skin.M416_quickNextended = 1010042236;
new_Skin.M416_stock = 1010042244;
new_Skin.M416_verical = 1010042243;
new_Skin.M416_angle = 1010042241;
new_Skin.M416_lightgrip = 1010042245;
new_Skin.M416_pink = 1010042246;
new_Skin.M416_lazer = 1010042247;
new_Skin.M416_thumb = 1010042242;
}

if (preferences.Config.Skin.M416 == 11) {
new_Skin.M416_1 = 1101004218;
new_Skin.M416_2 = 1010042181;
new_Skin.M416_3 = 1010042182;
new_Skin.M416_4 = 1010042183;
new_Skin.M416_flash = 1010042128;
new_Skin.M416_compe = 1010042127;
new_Skin.M416_silent = 1010042129;
new_Skin.M416_reddot = 1010042119;
new_Skin.M416_holo = 1010042118;
new_Skin.M416_x2 = 1010042117;
new_Skin.M416_x3 = 1010042116;
new_Skin.M416_x4 = 1010042115;
new_Skin.M416_x6 = 1010042114;
new_Skin.M416_quickMag = 1010042124;
new_Skin.M416_extendedMag = 1010042125;
new_Skin.M416_quickNextended = 1010042126;
new_Skin.M416_stock = 1010042137;
new_Skin.M416_verical = 1010042136;
new_Skin.M416_angle = 1010042134;
new_Skin.M416_lightgrip = 1010042138;
new_Skin.M416_pink = 1010042139;
new_Skin.M416_lazer = 1010042144;
new_Skin.M416_thumb = 1010042135;
}
if (preferences.Config.Skin.M416 == 12) {
new_Skin.M416_1 = 1101004226;
new_Skin.M416_2 = 1010042214;
new_Skin.M416_3 = 1010042215;
new_Skin.M416_4 = 1010042216;
new_Skin.M416_flash = 1010042238;
new_Skin.M416_compe = 1010042237;
new_Skin.M416_silent = 1010042239;
new_Skin.M416_reddot = 1010042233;
new_Skin.M416_holo = 1010042232;
new_Skin.M416_x2 = 1010042231;
new_Skin.M416_x3 = 1010042219;
new_Skin.M416_x4 = 1010042218;
new_Skin.M416_x6 = 1010042217;
new_Skin.M416_quickMag = 1010042235;
new_Skin.M416_extendedMag = 1010042234;
new_Skin.M416_quickNextended = 1010042236;
new_Skin.M416_stock = 1010042244;
new_Skin.M416_verical = 1010042243;
new_Skin.M416_angle = 1010042241;
new_Skin.M416_lightgrip = 1010042245;
new_Skin.M416_pink = 1010042246;
new_Skin.M416_lazer = 1010042247;
new_Skin.M416_thumb = 1010042242;
}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
if (preferences.Config.Skin.Groza == 0) {
new_Skin.Groza = 101005;
}
if (preferences.Config.Skin.Groza == 1) {
new_Skin.Groza = 1101005019;
}
if (preferences.Config.Skin.Groza == 2) {
new_Skin.Groza = 1101005025;
}
if (preferences.Config.Skin.Groza == 3) {
new_Skin.Groza = 1101005038;
}
if (preferences.Config.Skin.Groza == 4) {
new_Skin.Groza = 1101005043;
}
if (preferences.Config.Skin.Groza == 5) {
new_Skin.Groza = 1101005052;
}
if (preferences.Config.Skin.Groza == 6) {
new_Skin.Groza = 1101005082;
}
if (preferences.Config.Skin.Groza == 7) {
new_Skin.Groza = 1101005090;
}
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
if (preferences.Config.Skin.AUG == 0)
new_Skin.AUG = 101006;
if (preferences.Config.Skin.AUG == 1)
new_Skin.AUG = 1101006033;
if (preferences.Config.Skin.AUG == 2)
new_Skin.AUG = 1101006044;
if (preferences.Config.Skin.AUG == 3)
new_Skin.AUG = 1101006062;
if (preferences.Config.Skin.AUG == 4)
new_Skin.AUG = 1101006067;
if (preferences.Config.Skin.AUG == 5)
new_Skin.AUG = 1101006075;
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
if (preferences.Config.Skin.QBZ == 0)
new_Skin.QBZ = 101007;
if (preferences.Config.Skin.QBZ == 1)
new_Skin.QBZ = 1101007025;
if (preferences.Config.Skin.QBZ == 2)
new_Skin.QBZ = 1101007036;
if (preferences.Config.Skin.QBZ == 3)
new_Skin.QBZ = 1101007046;
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
if (preferences.Config.Skin.M762 == 0) {
new_Skin.M762 = 101008;
new_Skin.M762_Mag = 291008;
}
if (preferences.Config.Skin.M762 == 1) {
new_Skin.M762 = 1101008026;
new_Skin.M762_Mag = 1010080261;
}
if (preferences.Config.Skin.M762 == 2) {
new_Skin.M762 = 1101008051;
new_Skin.M762_Mag = 1010080511;
}
if (preferences.Config.Skin.M762 == 3) {
new_Skin.M762 = 1101008061;
new_Skin.M762_Mag = 1010080611;
}
if (preferences.Config.Skin.M762 == 4) {
new_Skin.M762 = 1101008081;
new_Skin.M762_Mag = 1010080811;
}
if (preferences.Config.Skin.M762 == 5) {
new_Skin.M762 = 1101008104;
new_Skin.M762_Mag = 1010081041;
}
if (preferences.Config.Skin.M762 == 6) {
new_Skin.M762 = 1101008116;
new_Skin.M762_Mag = 1010081161;
}
if (preferences.Config.Skin.M762 == 7) {
new_Skin.M762 = 1101008126;
new_Skin.M762_Mag = 1010081261;
}
if (preferences.Config.Skin.M762 == 8) {
new_Skin.M762 = 1101008136;
new_Skin.M762_Mag = 1101008136;
}
if (preferences.Config.Skin.M762 == 9) {
new_Skin.M762 = 1101008146;
new_Skin.M762_Mag = 1101008146;
}

////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
if (preferences.Config.Skin.ACE32 == 0)
new_Skin.ACE32 = 101102;
if (preferences.Config.Skin.ACE32 == 1)
new_Skin.ACE32 = 1101102007;
if (preferences.Config.Skin.ACE32 == 2)
new_Skin.ACE32 = 1101102017;
if (preferences.Config.Skin.ACE32 == 3)
new_Skin.ACE32 = 1101102025;
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
if (preferences.Config.Skin.UZI == 0)
new_Skin.UZI = 102001;
if (preferences.Config.Skin.UZI == 1)
new_Skin.UZI = 1102001024;
if (preferences.Config.Skin.UZI == 2)
new_Skin.UZI = 1102001036;
if (preferences.Config.Skin.UZI == 3)
new_Skin.UZI = 1102001058;
if (preferences.Config.Skin.UZI == 4)
new_Skin.UZI = 1102001069;
if (preferences.Config.Skin.UZI == 5)
new_Skin.UZI = 1102001089; 
if (preferences.Config.Skin.UZI == 6)
new_Skin.UZI = 1102001103; 
if (preferences.Config.Skin.UZI == 7)
new_Skin.UZI = 1102001102;
if (preferences.Config.Skin.UZI == 8)
new_Skin.UZI = 1102001112;
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
if (preferences.Config.Skin.UMP == 0)
new_Skin.UMP = 102002;
if (preferences.Config.Skin.UMP == 1)
new_Skin.UMP = 1102002043;
if (preferences.Config.Skin.UMP == 2)
new_Skin.UMP = 1102002053;
if (preferences.Config.Skin.UMP == 3)
new_Skin.UMP = 1102002061;
if (preferences.Config.Skin.UMP == 4)
new_Skin.UMP = 1102002066;
if (preferences.Config.Skin.UMP == 5)
new_Skin.UMP = 1102002090;
if (preferences.Config.Skin.UMP == 6)
new_Skin.UMP = 1102002112;
if (preferences.Config.Skin.UMP == 7)
new_Skin.UMP = 1102002119;
if (preferences.Config.Skin.UMP == 8)
new_Skin.UMP = 1102002124;
if (preferences.Config.Skin.UMP == 9)
new_Skin.UMP = 1102002129;
if (preferences.Config.Skin.UMP == 10)
new_Skin.UMP = 1102002136;
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
if (preferences.Config.Skin.Vector == 0)
new_Skin.Vector = 102003;
if (preferences.Config.Skin.Vector == 1)
new_Skin.Vector = 1102003020;
if (preferences.Config.Skin.Vector == 2)
new_Skin.Vector = 1102003031;
if (preferences.Config.Skin.Vector == 3)
new_Skin.Vector = 1102003049;
if (preferences.Config.Skin.Vector == 4)
new_Skin.Vector = 1102003048;
if (preferences.Config.Skin.Vector == 5)
new_Skin.Vector = 1102003065;
if (preferences.Config.Skin.Vector == 6)
new_Skin.Vector = 1102003072;
if (preferences.Config.Skin.Vector == 7)
new_Skin.Vector = 1102003080;
if (preferences.Config.Skin.Vector == 8)
new_Skin.Vector = 1102003100;
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
if (preferences.Config.Skin.Thompson == 0)
new_Skin.Thompson = 102004;
if (preferences.Config.Skin.Thompson == 1)
new_Skin.Thompson = 1102004018;
if (preferences.Config.Skin.Thompson == 2)
new_Skin.Thompson = 1102004034;
if (preferences.Config.Skin.Thompson == 3)
new_Skin.Thompson = 1102004049;
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
if (preferences.Config.Skin.Bizon == 0)
new_Skin.Bizon = 102005;
if (preferences.Config.Skin.Bizon == 1)
new_Skin.Bizon = 1102005007;
if (preferences.Config.Skin.Bizon == 2)
new_Skin.Bizon = 1102005020;
if (preferences.Config.Skin.Bizon == 3)
new_Skin.Bizon = 1102005041;
if (preferences.Config.Skin.Bizon == 4)
new_Skin.Bizon = 1102005064;
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
if (preferences.Config.Skin.K98 == 0)
new_Skin.K98 = 103001;
if (preferences.Config.Skin.K98 == 1)
new_Skin.K98 = 1103001060;
if (preferences.Config.Skin.K98 == 2)
new_Skin.K98 = 1103001079;
if (preferences.Config.Skin.K98 == 3)
new_Skin.K98 = 1103001101;
if (preferences.Config.Skin.K98 == 4)
new_Skin.K98 = 1103001145;
if (preferences.Config.Skin.K98 == 5)
new_Skin.K98 = 1103001160;
if (preferences.Config.Skin.K98 == 6)
new_Skin.K98 = 1103001179;
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
if (new_Skin.M24 == 0)
new_Skin.M24 = 103002;
if (preferences.Config.Skin.M24 == 1)
new_Skin.M24 = 1103002018;
if (preferences.Config.Skin.M24 == 2)
new_Skin.M24 = 1103002030;
if (preferences.Config.Skin.M24 == 3)
new_Skin.M24 = 1103002048;
if (preferences.Config.Skin.M24 == 4)
new_Skin.M24 = 1103002047;
if (preferences.Config.Skin.M24 == 5)
new_Skin.M24 = 1103002059;
if (preferences.Config.Skin.M24 == 6)
new_Skin.M24 = 1103002087;
if (preferences.Config.Skin.M24 == 7)
new_Skin.M24 = 1103002094;
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
if (preferences.Config.Skin.AWM == 0)
new_Skin.AWM = 103003;
if (preferences.Config.Skin.AWM == 1)
new_Skin.AWM = 1103003022;
if (preferences.Config.Skin.AWM == 2)
new_Skin.AWM = 1103003030;
if (preferences.Config.Skin.AWM == 3)
new_Skin.AWM = 1103003042;
if (preferences.Config.Skin.AWM == 4)
new_Skin.AWM = 1103003079;
if (preferences.Config.Skin.AWM == 5)
new_Skin.AWM = 1103003062;
if (preferences.Config.Skin.AWM == 6)
new_Skin.AWM = 1103003087;
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
if (preferences.Config.Skin.DP28 == 0)
new_Skin.DP28 = 105002;
if (preferences.Config.Skin.DP28 == 1)
new_Skin.DP28 = 1105002018;
if (preferences.Config.Skin.DP28 == 2)
new_Skin.DP28 = 1105002035;
if (preferences.Config.Skin.DP28 == 3)
new_Skin.DP28 = 1105002058;
if (preferences.Config.Skin.DP28 == 4)
new_Skin.DP28 = 1105002063;
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
if (new_Skin.M249 == 0)
new_Skin.M249 = 105001;
new_Skin.M249s = 205009;
if (preferences.Config.Skin.M249 == 1)
new_Skin.M249 = 1105001020;
new_Skin.M249s = 1050010351;
if (preferences.Config.Skin.M249 == 2)
new_Skin.M249 = 1105001034;
new_Skin.M249s = 1050010412;
if (preferences.Config.Skin.M249 == 3)
new_Skin.M249 = 1105001048;
new_Skin.M249s = 1050010482;
if (preferences.Config.Skin.M249 == 4)
new_Skin.M249 = 1105001054;
new_Skin.M249s = 1050010542;

////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

 if (preferences.Config.Skin.Bigfoot == 0)
new_Skin.Bigfoot = 1953001;
if (preferences.Config.Skin.Bigfoot == 1)
new_Skin.Bigfoot = 1953004;
if (preferences.Config.Skin.Bigfoot == 2)
new_Skin.Bigfoot = 1953011;
if (preferences.Config.Skin.Bigfoot == 3)
new_Skin.Bigfoot = 1953012;


if (preferences.Config.Skin.OMirado == 0)
new_Skin.OMirado = 1915001;
if (preferences.Config.Skin.OMirado == 1)
new_Skin.OMirado = 1915011;
if (preferences.Config.Skin.OMirado == 2)
new_Skin.OMirado = 1915099;

if (preferences.Config.Skin.Mirado == 3)
new_Skin.Mirado = 1914001;
if (preferences.Config.Skin.Mirado == 4)
new_Skin.Mirado = 1914011;

if (preferences.Config.Skin.Moto == 0)
new_Skin.Moto = 1901001;
if (preferences.Config.Skin.Moto == 1)
new_Skin.Moto = 1901073;
if (preferences.Config.Skin.Moto == 2)
new_Skin.Moto = 1901074;
if (preferences.Config.Skin.Moto == 3)
new_Skin.Moto = 1901075;
if (preferences.Config.Skin.Moto == 4)
new_Skin.Moto = 1901047;
if (preferences.Config.Skin.Moto == 5)
new_Skin.Moto = 1901085;
if (preferences.Config.Skin.Moto == 6)
new_Skin.Moto = 1901076;
if (preferences.Config.Skin.Moto == 7)
new_Skin.Moto = 1901027;
if (preferences.Config.Skin.Moto == 8)
new_Skin.Moto = 1901018;
if (preferences.Config.Skin.Moto == 9)
new_Skin.Moto = 1901085;
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

if (preferences.Config.Skin.Buggy == 0)
new_Skin.Buggy = 1907001;
if (preferences.Config.Skin.Buggy == 1)
new_Skin.Buggy = 1907047;
if (preferences.Config.Skin.Buggy == 2)
new_Skin.Buggy = 1907009;
if (preferences.Config.Skin.Buggy == 3)
new_Skin.Buggy = 1907010;
if (preferences.Config.Skin.Buggy == 4)
new_Skin.Buggy = 1907011;
if (preferences.Config.Skin.Buggy == 5)
new_Skin.Buggy = 1907012;
if (preferences.Config.Skin.Buggy == 6)
new_Skin.Buggy = 1907013;
if (preferences.Config.Skin.Buggy == 7)
new_Skin.Buggy = 1907014;
if (preferences.Config.Skin.Buggy == 8)
new_Skin.Buggy = 1907015;
if (preferences.Config.Skin.Buggy == 9)
new_Skin.Buggy = 1907016;
if (preferences.Config.Skin.Buggy == 10)
new_Skin.Buggy = 1907017;
if (preferences.Config.Skin.Buggy == 11)
new_Skin.Buggy = 1907018;
if (preferences.Config.Skin.Buggy == 12)
new_Skin.Buggy = 1907019;
if (preferences.Config.Skin.Buggy == 13)
new_Skin.Buggy = 1907020;
if (preferences.Config.Skin.Buggy == 14)
new_Skin.Buggy = 1907021;
if (preferences.Config.Skin.Buggy == 15)
new_Skin.Buggy = 1907022;
if (preferences.Config.Skin.Buggy == 16)
new_Skin.Buggy = 1907023;
if (preferences.Config.Skin.Buggy == 17)
new_Skin.Buggy = 1907024;
if (preferences.Config.Skin.Buggy == 18)
new_Skin.Buggy = 1907025;
if (preferences.Config.Skin.Buggy == 19)
new_Skin.Buggy = 1907026;
if (preferences.Config.Skin.Buggy == 20)
new_Skin.Buggy = 1907027;
if (preferences.Config.Skin.Buggy == 21)
new_Skin.Buggy = 1907028;
if (preferences.Config.Skin.Buggy == 22)
new_Skin.Buggy = 1907029;
if (preferences.Config.Skin.Buggy == 23)
new_Skin.Buggy = 1907030;
if (preferences.Config.Skin.Buggy == 24)
new_Skin.Buggy = 1907031;
if (preferences.Config.Skin.Buggy == 25)
new_Skin.Buggy = 1907032;
if (preferences.Config.Skin.Buggy == 26)
new_Skin.Buggy = 1907033;
if (preferences.Config.Skin.Buggy == 27)
new_Skin.Buggy = 1907034;
if (preferences.Config.Skin.Buggy == 28)
new_Skin.Buggy = 1907035;
if (preferences.Config.Skin.Buggy == 29)
new_Skin.Buggy = 1907036;
if (preferences.Config.Skin.Buggy == 30)
new_Skin.Buggy = 1907037;
if (preferences.Config.Skin.Buggy == 31)
new_Skin.Buggy = 1907038;
if (preferences.Config.Skin.Buggy == 32)
new_Skin.Buggy = 1907039;
if (preferences.Config.Skin.Buggy == 33)
new_Skin.Buggy = 1907040;

if (preferences.Config.Skin.Dacia == 0)
new_Skin.Dacia = 1903001;
if (preferences.Config.Skin.Dacia == 1)
new_Skin.Dacia = 1903076;
if (preferences.Config.Skin.Dacia == 2)
new_Skin.Dacia = 1903079;
if (preferences.Config.Skin.Dacia == 3)
new_Skin.Dacia = 1903071;
if (preferences.Config.Skin.Dacia == 4)
new_Skin.Dacia = 1903014;
if (preferences.Config.Skin.Dacia == 5)
new_Skin.Dacia = 1903017;
if (preferences.Config.Skin.Dacia == 6)
new_Skin.Dacia = 1903035;
if (preferences.Config.Skin.Dacia == 7)
new_Skin.Dacia = 1903087;
if (preferences.Config.Skin.Dacia == 8)
new_Skin.Dacia = 1903088;
if (preferences.Config.Skin.Dacia == 9)
new_Skin.Dacia = 1903089;
if (preferences.Config.Skin.Dacia == 10)
new_Skin.Dacia = 1903090;
if (preferences.Config.Skin.Dacia == 11)
new_Skin.Dacia = 1903074;
if (preferences.Config.Skin.Dacia == 12)
new_Skin.Dacia = 1903075;
if (preferences.Config.Skin.Dacia == 13)
new_Skin.Dacia = 1903072;
if (preferences.Config.Skin.Dacia == 14)
new_Skin.Dacia = 1903073;
if (preferences.Config.Skin.Dacia == 15)
new_Skin.Dacia = 1903080;
if (preferences.Config.Skin.Dacia == 16)
new_Skin.Dacia = 1903189;
if (preferences.Config.Skin.Dacia == 17)
new_Skin.Dacia = 1903190;
if (preferences.Config.Skin.Dacia == 18)
new_Skin.Dacia = 1903191;
if (preferences.Config.Skin.Dacia == 19)
new_Skin.Dacia = 1903192;
if (preferences.Config.Skin.Dacia == 20)
new_Skin.Dacia = 1903193;
if (preferences.Config.Skin.Dacia == 21)
new_Skin.Dacia = 1903197;
if (preferences.Config.Skin.Dacia == 22)
new_Skin.Dacia = 1903212;
if (preferences.Config.Skin.Dacia == 23)
new_Skin.Dacia = 1903213;
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////


if (preferences.Config.Skin.MiniBus == 0)
new_Skin.MiniBus = 1904001;
if (preferences.Config.Skin.MiniBus == 1)
new_Skin.MiniBus = 1904005;
if (preferences.Config.Skin.MiniBus == 2)
new_Skin.MiniBus = 1904006;
if (preferences.Config.Skin.MiniBus == 3)
new_Skin.MiniBus = 1904007;
if (preferences.Config.Skin.MiniBus == 4)
new_Skin.MiniBus = 1904008;
if (preferences.Config.Skin.MiniBus == 5)
new_Skin.MiniBus = 1904009;
if (preferences.Config.Skin.MiniBus == 6)
new_Skin.MiniBus = 1904010;
if (preferences.Config.Skin.MiniBus == 7)
new_Skin.MiniBus = 1904011;
if (preferences.Config.Skin.MiniBus == 8)
new_Skin.MiniBus = 1904012;
if (preferences.Config.Skin.MiniBus == 9)
new_Skin.MiniBus = 1904013;
if (preferences.Config.Skin.MiniBus == 10)
new_Skin.MiniBus = 1904014;
if (preferences.Config.Skin.MiniBus == 11)
new_Skin.MiniBus = 1904015;
if (preferences.Config.Skin.MiniBus == 12)
new_Skin.MiniBus = 1904004;

if (preferences.Config.Skin.CoupeRP == 0)
new_Skin.CoupeRP = 1961001;
if (preferences.Config.Skin.CoupeRP == 1)
new_Skin.CoupeRP = 1961024;
if (preferences.Config.Skin.CoupeRP == 2)
new_Skin.CoupeRP = 1961047;
if (preferences.Config.Skin.CoupeRP == 3)
new_Skin.CoupeRP = 1961034;
if (preferences.Config.Skin.CoupeRP == 4)
new_Skin.CoupeRP = 1961018;
if (preferences.Config.Skin.CoupeRP == 5)
new_Skin.CoupeRP = 1961007;
if (preferences.Config.Skin.CoupeRP == 6)
new_Skin.CoupeRP = 1961010;
if (preferences.Config.Skin.CoupeRP == 7)
new_Skin.CoupeRP = 1961049;
if (preferences.Config.Skin.CoupeRP == 8)
new_Skin.CoupeRP = 1961048;
if (preferences.Config.Skin.CoupeRP == 9)
new_Skin.CoupeRP = 1961012;
if (preferences.Config.Skin.CoupeRP == 10)
new_Skin.CoupeRP = 1961013;
if (preferences.Config.Skin.CoupeRP == 11)
new_Skin.CoupeRP = 1961014;
if (preferences.Config.Skin.CoupeRP == 12)
new_Skin.CoupeRP = 1961015;
if (preferences.Config.Skin.CoupeRP == 13)
new_Skin.CoupeRP = 1961016;
if (preferences.Config.Skin.CoupeRP == 14)
new_Skin.CoupeRP = 1961017;
if (preferences.Config.Skin.CoupeRP == 15)
new_Skin.CoupeRP = 1961020;
if (preferences.Config.Skin.CoupeRP == 16)
new_Skin.CoupeRP = 1961021;
if (preferences.Config.Skin.CoupeRP == 17)
new_Skin.CoupeRP = 1961025;
if (preferences.Config.Skin.CoupeRP == 18)
new_Skin.CoupeRP = 1961029;
if (preferences.Config.Skin.CoupeRP == 19)
new_Skin.CoupeRP = 1961030;
if (preferences.Config.Skin.CoupeRP == 20)
new_Skin.CoupeRP = 1961031;
if (preferences.Config.Skin.CoupeRP == 21)
new_Skin.CoupeRP = 1961032;
if (preferences.Config.Skin.CoupeRP == 22)
new_Skin.CoupeRP = 1961033;
if (preferences.Config.Skin.CoupeRP == 23)
new_Skin.CoupeRP = 1961035;
if (preferences.Config.Skin.CoupeRP == 24)
new_Skin.CoupeRP = 1961036;
if (preferences.Config.Skin.CoupeRP == 22)
new_Skin.CoupeRP = 1961037;
if (preferences.Config.Skin.CoupeRP == 26)
new_Skin.CoupeRP = 1961038;
if (preferences.Config.Skin.CoupeRP == 27)
new_Skin.CoupeRP = 1961039;
if (preferences.Config.Skin.CoupeRP == 28)
new_Skin.CoupeRP = 1961040;
if (preferences.Config.Skin.CoupeRP == 29)
new_Skin.CoupeRP = 1961041;
if (preferences.Config.Skin.CoupeRP == 30)
new_Skin.CoupeRP = 1961042;
if (preferences.Config.Skin.CoupeRP == 31)
new_Skin.CoupeRP = 1961043;
if (preferences.Config.Skin.CoupeRP == 32)
new_Skin.CoupeRP = 1961044;
if (preferences.Config.Skin.CoupeRP == 33)
new_Skin.CoupeRP = 1961045;
if (preferences.Config.Skin.CoupeRP == 34)
new_Skin.CoupeRP = 1961046;
if (preferences.Config.Skin.CoupeRP == 35)
new_Skin.CoupeRP = 1961050;
if (preferences.Config.Skin.CoupeRP == 36)
new_Skin.CoupeRP = 1961051;
if (preferences.Config.Skin.CoupeRP == 37)
new_Skin.CoupeRP = 1961052;
if (preferences.Config.Skin.CoupeRP == 38)
new_Skin.CoupeRP = 1961053;
if (preferences.Config.Skin.CoupeRP == 39)
new_Skin.CoupeRP = 1961054;
if (preferences.Config.Skin.CoupeRP == 40)
new_Skin.CoupeRP = 1961055;
if (preferences.Config.Skin.CoupeRP == 41)
new_Skin.CoupeRP = 1961056;
if (preferences.Config.Skin.CoupeRP == 42)
new_Skin.CoupeRP = 1961057;

////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

if (preferences.Config.Skin.UAZ == 0)
new_Skin.UAZ = 1908001;
if (preferences.Config.Skin.UAZ == 1)
new_Skin.UAZ = 1908067;
if (preferences.Config.Skin.UAZ == 2)
new_Skin.UAZ = 1908061;
if (preferences.Config.Skin.UAZ == 3)
new_Skin.UAZ = 1908032;
if (preferences.Config.Skin.UAZ == 4)
new_Skin.UAZ = 1908068;
if (preferences.Config.Skin.UAZ == 5)
new_Skin.UAZ = 1908066;
if (preferences.Config.Skin.UAZ == 6)
new_Skin.UAZ = 1908075;
if (preferences.Config.Skin.UAZ == 7)
new_Skin.UAZ = 1908076;
if (preferences.Config.Skin.UAZ == 8)
new_Skin.UAZ = 1908077;
if (preferences.Config.Skin.UAZ == 9)
new_Skin.UAZ = 1908078;
if (preferences.Config.Skin.UAZ == 10)
new_Skin.UAZ = 1908084;
if (preferences.Config.Skin.UAZ == 11)
new_Skin.UAZ = 1908085;
if (preferences.Config.Skin.UAZ == 12)
new_Skin.UAZ = 1908086;
if (preferences.Config.Skin.UAZ == 13)
new_Skin.UAZ = 1908088;
if (preferences.Config.Skin.UAZ == 14)
new_Skin.UAZ = 1908089;
if (preferences.Config.Skin.UAZ == 15)
new_Skin.UAZ = 1908188;
if (preferences.Config.Skin.UAZ == 16)
new_Skin.UAZ = 1908189;
if (preferences.Config.Skin.UAZ == 17)
new_Skin.UAZ = 1957001;
 
 if (preferences.Config.Skin.Boat == 0)
new_Skin.Boat = 1911001;
if (preferences.Config.Skin.Boat == 1)
new_Skin.Boat = 1911013;
if (preferences.Config.Skin.Boat == 2)
new_Skin.Boat = 1911003;
if (preferences.Config.Skin.Boat == 3)
new_Skin.Boat = 1911004;
if (preferences.Config.Skin.Boat == 4)
new_Skin.Boat = 1911005;
if (preferences.Config.Skin.Boat == 5)
new_Skin.Boat = 1911006;
if (preferences.Config.Skin.Boat == 6)
new_Skin.Boat = 1911007;
if (preferences.Config.Skin.Boat == 7)
new_Skin.Boat = 1911008;
if (preferences.Config.Skin.Boat == 8)
new_Skin.Boat = 1911009;
if (preferences.Config.Skin.Boat == 9)
new_Skin.Boat = 1911010;
if (preferences.Config.Skin.Boat == 10)
new_Skin.Boat = 1911011;
if (preferences.Config.Skin.Boat == 11)
new_Skin.Boat = 1911012;

}

int scar[] = { 101003,1010031,1010032,1010033,1010034,1010035,1010036,1010037,1010039, 1101003057, 1101003070, 1101003080, 1101003119, 1101003146, 1101003167, 1101003181};
int akmv[] = { 101001,1010011,1010012,1010013,1010014,1010015,1010016,1010017,1010019,1101001089, 1101001103, 1101001116, 1101001128, 1101001143, 1101001154, 1101001174,1101001213,1101001231,1101001242,1010012561,1010012491};
int m7[] = { 101008,1010081,1010082,1010083,1010084,1010085,1010086,1010087,1010089, 1101008026, 1101008051, 1101008061, 1101008081, 1101008104, 1101008116, 1101008126,1010081381};
int awm[] = { 103003,1030033,1030034,1030035,1030036,1030037,1030039, 1103003022, 1103003030, 1103003042, 1103003051, 1103003062};
int kar[] = { 103001, 1103001060, 1103001079, 1103001101, 1103001145, 1103001160, 1103001179};
int m24[] = { 103002,1030021,1030022,1030023,1030024,1030025,1030026,1030027, 1103002018, 1103002030, 1103002048, 1103002056, 1103002087};
int dp[] = { 105002, 1105002018, 1105002035, 1105002058, 1105002063};
int m249[] = { 105001, 1105001020, 1105001034, 1105001048, 1105001054};
int groza[] = { 101005,1010051,1010052,1010053,1010054,1010055,1010056,1010057,1010059, 1101005019, 1101005025, 1101005038, 1101005043, 1101005052, 1101005082};
int aug[] = { 101006, 1101006033, 1101006044, 1101006062};
int m16[] = { 101002, 1101002029, 1101002056, 1101002068, 1101002081, 1101002103};
int uzi[] = { 102001, 1102001024, 1102001036, 1102001058, 1102001069, 1102001089, 1102001102};
int ump[] = { 102002, 1102002043, 1102002061, 1102002090, 1102002117, 1102002124, 1102002129, 1102002136};
int vector[] = { 102003, 1102003020, 1102003031, 1102003065, 1102003080};
int tommy[] = { 102004, 1102004018, 1102004034};
int bizon[] = { 102005, 1102005007, 1102005020, 1102005041};
int ace32[] = { 101102, 1101102007, 1101102017,1011020228};
int pan[] = { 108004, 1108004125, 1108004145, 1108004160, 1108004283, 1108004337, 1108004356, 1108004365, 1108004054, 1108004008};
int m249s[] = { 205009, 1050010351, 1050010412, 1050010482, 1050010542};
int akmmag[] = { 291001,204013,204011,204012,1010010891, 1010011031, 1010011161, 1010011281, 1010011431, 1010011541, 1010011741,1010012131,1010012311,1010012421};
int m7mag[] = { 291008,204013,204011,204012,1010080261, 1010080511, 1010080611, 1010080811, 1010081041, 1010081161, 1010081261};
int scarmag[] = { 291003,204013,204011,204012,1010030571, 1010030701, 1010030801, 1010031191, 1010031461, 1010031671, 1010031811};

int m16s[] = { 205007, 1010020292, 1010020562, 1010020682, 1010020812, 1010021032};
int m16mag[] = { 291002,204013,204011,204012, 1010020291, 1010020561, 1010020681, 1010020811, 1010021031};
int mk14[] = {103007,1030071,1030072,1030073,1030074,1030075,1030076,1030077,1103007020,1103007028};
int P90[] = {102105,1102105001,1102105002,1102105003,1102105004};
int MG3[] = {105010,1105010019,1105010008,1105010009,1105010010,1105010011};
int SuitX[] = {403003,1405628, 1405870, 1405983, 1406152, 1406311, 1406475, 1406638,1406872,1406971,1407103,1407366,1406469, 1406641,1405174,1400687,1407275,1407329,1407330,1405145, 1400782, 1405860, 1400324, 1400288,1400117, 1405436, 1405433, 1405434, 1405435, 1405340, 1405341, 1405334,1400106};

int HatX[] = {40604001,1410085,1400426,1402218,1402065};
int PantX[] = {404026,1404050,1400650,1404268,1404167,1404191};
int ShoeX[] = {405000,1404051,1400651,1404192,1404293};

int Bag[] = { 501006,501005,501004,501003,501002,501001,1501003550,1501003277,1501003321,1501003443,1501003265,1501003051,1501003220,1501003174,1501003466,1501003043,1501003093,1501003118,1501003024};
int Helmet[] = { 502001,502002,502003,1502003014,1502003028,1502003023,1501002443,1502003031,1502003033,1502003069,1502003261, 1502003009,1502003018,1502003047,1502003086,1502003151};

int m4mag[] = { 291004,204013,204011,204012,1010040461,1010040611,1010040781,1010040861,1010040981,1010041381,1010041631,1010042011,1010042073,1010042153};
int m4v[] = { 101004, 1101004046, 1101004062, 1101004078, 1101004086, 1101004098, 1101004138, 1101004163,1101004201,1101004209,1101004218 ,1101004226};
int m4sight[] = { 203008,1010040462,1010040612,1010040782,1010040862,1010040982,1010041382,1010041632,1010042012,1010042083,1010042163};
int m4stock[] = { 205005,1010040463,1010040613,1010040783,1010040863,1010040983,1010041383,1010041633,1010042013,1010042093,1010042173};
int m4stock1[] = { 205002,1010040480,205002,205002,205002,205002,1010041146,1010041579,1010041966,1010042137,1010042173};
int m4reddot[] = { 203001,1010040470,203001,203001,203001,203001,1010041128,1010041566,1010041948,1010042029,1010042119};
int m4x3[] = {203014, 1010040467, 203014, 203014, 203014, 1010041125, 1010041560, 1010041945, 1010042026, 1010042219, 1010042116, 1010042219};
int m4x4[] = { 203004, 1010040466, 203004, 203004, 203004, 1010041124, 1010041554, 1010041944, 1010042025, 1010042218, 1010042115, 1010042218 };
int m4x6[] = { 203015, 1010040481, 203015, 203015, 203015, 203015, 203015, 1010041967, 1010042024, 1010042217, 1010042114, 1010042217 };



static int prevXSuits = preferences.Config.Skin.XSuits;

static bool callFunction = false;
#pragma mark - MTKViewDelegate
namespace Variables {
int ActiveTab = 1;
}

int aimbotIntensity = 2;
const char *aimbotIntensityText[] = {"Super Low",  "Low",  "Medium",    "High",
                                     "Super High", "Lock", "Super Lock"};
const char *aimbotTocDoText[] = {"SiÃªu Tháº¥p", "Tháº¥p", "Trung BÃ¬nh", "Cao",
                                 "SiÃªu Cao",  "KhÃ³a", "SiÃªu KhÃ³a"};

bool callNotify = false;

bool isJailbroken() {
  // Rootfull
  if ([[NSFileManager defaultManager]
          fileExistsAtPath:@"/Library/MobileSubstrate/MobileSubstrate.dylib"]) {
    return true;
  }
  if ([[NSFileManager defaultManager] fileExistsAtPath:@"/bin/bash"]) {
    return true;
  }
  if ([[NSFileManager defaultManager] fileExistsAtPath:@"/etc/apt"]) {
    return true;
  }

  if ([[NSFileManager defaultManager] fileExistsAtPath:@"/usr/sbin/sshd"]) {
    return true;
  }

  if ([[UIApplication sharedApplication]
          canOpenURL:[NSURL URLWithString:@"cydia://package/Check.Packages"]]) {
    return true;
  }
  // Rootless
  if ([[NSFileManager defaultManager]
          fileExistsAtPath:@"/var/jb/usr/sbin/sshd"]) {
    return true;
  }

  if ([[NSFileManager defaultManager] fileExistsAtPath:@"/var/jb"]) {
    return true;
  }

  if ([[UIApplication sharedApplication]
          canOpenURL:[NSURL URLWithString:@"sileo://source/Check.Packages"]]) {
    return true;
  }
  return false;
}

- (void)drawInMTKView:(MTKView *)view {

  ImGuiIO &io = ImGui::GetIO();
  io.DisplaySize.x = view.bounds.size.width;
  io.DisplaySize.y = view.bounds.size.height;
  [self readIniConfig];

#if TARGET_OS_OSX
  CGFloat framebufferScale = view.window.screen.backingScaleFactor
                                 ?: NSScreen.mainScreen.backingScaleFactor;
#else
  CGFloat framebufferScale = view.window.screen.nativeScale;
#endif
  io.DisplayFramebufferScale = ImVec2(framebufferScale, framebufferScale);
  io.DeltaTime = 1 / float(view.preferredFramesPerSecond ?: 60);

  id<MTLCommandBuffer> commandBuffer = [self.commandQueue commandBuffer];

  if (MenDeal == true) {
    [self.view setUserInteractionEnabled:YES];
  } else if (MenDeal == false) {
    [self.view setUserInteractionEnabled:NO];
  }

  MTLRenderPassDescriptor *renderPassDescriptor =
      view.currentRenderPassDescriptor;
  if (renderPassDescriptor != nil) {
    id<MTLRenderCommandEncoder> renderEncoder =
        [commandBuffer renderCommandEncoderWithDescriptor:renderPassDescriptor];
    [renderEncoder pushDebugGroup:@""];

    ImGui_ImplMetal_NewFrame(renderPassDescriptor);
    ImGui::NewFrame();

    CGFloat x = (([UIApplication sharedApplication]
                      .windows[0]
                      .rootViewController.view.frame.size.width) -
                 360) /
                2;
    CGFloat y = (([UIApplication sharedApplication]
                      .windows[0]
                      .rootViewController.view.frame.size.height) -
                 360) /
                2;

    ImGuiIO &Io = ImGui::GetIO();
    ImGui::SetNextWindowPos(
        ImVec2(Io.DisplaySize.x * 0.5f, Io.DisplaySize.y * 0.5f),
        ImGuiCond_FirstUseEver, ImVec2(0.5f, 0.5f));
    ImGui::SetNextWindowSize(ImVec2(480, 300), ImGuiCond_FirstUseEver);

    if (MenDeal == true) {
      // ââââââââââââââââââââââââââââââââââââââââââââââââââââ
      // â  NEON CYBER  |  720 x 420 px    â
      // ââââââââââââââââââââââââââââââââââââââââââââââââââââ
      const float MW = 720.0f, MH = 420.0f;
      const float HEADER_H  = 38.0f;   // top header bar
      const float TOPBAR_H  = 34.0f;   // tab bar
      const float SIDEBAR_W = 150.0f;  // right info panel
      const float CONTENT_W = MW - SIDEBAR_W - 12.0f;

      ImGui::SetNextWindowSize(ImVec2(MW, MH), ImGuiCond_Always);
      ImGui::PushStyleVar(ImGuiStyleVar_WindowPadding, ImVec2(0, 0));
      ImGui::PushStyleVar(ImGuiStyleVar_ItemSpacing,   ImVec2(8, 5));

      ImGui::Begin("##KNT_MAIN", &MenDeal,
                   ImGuiWindowFlags_NoTitleBar  |
                   ImGuiWindowFlags_NoResize    |
                   ImGuiWindowFlags_NoCollapse  |
                   ImGuiWindowFlags_NoScrollbar |
                   ImGuiWindowFlags_NoScrollWithMouse);

      ImDrawList *dl = ImGui::GetWindowDrawList();
      ImVec2 wpos   = ImGui::GetWindowPos();

      // âââââââââââââââââââââââââââââââââââââââââââââââââââââ
      //  HEADER BAR (gradient + title + close)
      // âââââââââââââââââââââââââââââââââââââââââââââââââââââ
      {
        ImVec2 hMin = wpos;
        ImVec2 hMax = ImVec2(wpos.x + MW, wpos.y + HEADER_H);
        dl->AddRectFilledMultiColor(hMin, hMax,
          IM_COL32(0,  32,  55, 255), IM_COL32(0, 18, 38, 255),
          IM_COL32(0, 12, 28, 255),   IM_COL32(0, 22, 45, 255));
        // neon top accent line
        dl->AddLine(ImVec2(hMin.x, hMin.y),
                    ImVec2(hMax.x, hMin.y), IM_COL32(0, 210, 255, 200), 2.0f);
        // bottom separator
        dl->AddLine(ImVec2(hMin.x, hMax.y),
                    ImVec2(hMax.x, hMax.y), IM_COL32(0, 130, 160, 90), 1.0f);
      }

      // Title text
      ImGui::SetCursorPos(ImVec2(12.0f, (HEADER_H - ImGui::GetTextLineHeight()) * 0.5f));
      ImGui::PushStyleColor(ImGuiCol_Text, ImVec4(0.0f, 0.95f, 1.0f, 1.0f));
      ImGui::SetWindowFontScale(1.05f);
      ImGui::Text(ICON_FA_CROSSHAIRS "  KENTOS");
      ImGui::PopStyleColor();
      ImGui::SetWindowFontScale(1.0f);

      // Version badge
      ImGui::SetCursorPos(ImVec2(MW - SIDEBAR_W - 10.0f,
                                  (HEADER_H - ImGui::GetTextLineHeight()) * 0.5f));
      ImGui::PushStyleColor(ImGuiCol_Text, ImVec4(0.5f, 0.5f, 0.6f, 1.0f));
      ImGui::Text("");
      ImGui::PopStyleColor();

      // Close [X] button
      ImGui::SetCursorPos(ImVec2(MW - 38.0f, 4.0f));
      ImGui::PushStyleColor(ImGuiCol_Button,        ImVec4(0.55f, 0.05f, 0.05f, 0.95f));
      ImGui::PushStyleColor(ImGuiCol_ButtonHovered, ImVec4(0.90f, 0.10f, 0.10f, 1.00f));
      ImGui::PushStyleColor(ImGuiCol_ButtonActive,  ImVec4(1.00f, 0.00f, 0.00f, 1.00f));
      ImGui::PushStyleVar(ImGuiStyleVar_FrameRounding, 3.0f);
      if (ImGui::Button("  X  ", ImVec2(30, HEADER_H - 8.0f)))
        MenDeal = false;
      ImGui::PopStyleVar();
      ImGui::PopStyleColor(3);

      // âââââââââââââââââââââââââââââââââââââââââââââââââââââ
      //  TAB BAR (horizontal row below header)
      // âââââââââââââââââââââââââââââââââââââââââââââââââââââ
      float tabY = HEADER_H;
      {
        ImVec2 tbMin = ImVec2(wpos.x, wpos.y + tabY);
        ImVec2 tbMax = ImVec2(wpos.x + MW - SIDEBAR_W, wpos.y + tabY + TOPBAR_H);
        dl->AddRectFilled(tbMin, tbMax, IM_COL32(5, 10, 22, 240));
        dl->AddLine(ImVec2(tbMin.x, tbMax.y), ImVec2(tbMax.x, tbMax.y),
                    IM_COL32(0, 100, 130, 100), 1.0f);
      }

      struct TabDef { const char *icon; const char *label; int id; };
      TabDef tabs[] = {
        { ICON_FA_HOME,       "",   1 },
        { ICON_FA_EYE,        "", 2 },
        { ICON_FA_CROSSHAIRS, "", 3 },
        { ICON_FA_COG,        "",   4 },
        { ICON_FA_MAGIC,      "",   5 },
      };
      const int  N_TABS   = 5;
      const float TAB_W   = (MW - SIDEBAR_W) / (float)N_TABS;

      for (int i = 0; i < N_TABS; i++) {
        bool active = (Settings::Tab == tabs[i].id);
        ImGui::SetCursorPos(ImVec2(i * TAB_W, tabY + 3.0f));

        if (active) {
          // active tab highlight
          ImVec2 ta = ImVec2(wpos.x + i * TAB_W, wpos.y + tabY);
          ImVec2 tb = ImVec2(ta.x + TAB_W, ta.y + TOPBAR_H);
          dl->AddRectFilled(ta, tb, IM_COL32(0, 55, 75, 200));
          dl->AddLine(ImVec2(ta.x, ta.y),
                      ImVec2(tb.x, ta.y), IM_COL32(0, 210, 255, 230), 2.5f);
          ImGui::PushStyleColor(ImGuiCol_Text, ImVec4(0.0f, 0.95f, 1.0f, 1.0f));
        } else {
          ImGui::PushStyleColor(ImGuiCol_Text, ImVec4(0.50f, 0.58f, 0.65f, 1.0f));
        }

        ImGui::PushStyleColor(ImGuiCol_Button,        ImVec4(0,0,0,0));
        ImGui::PushStyleColor(ImGuiCol_ButtonHovered, ImVec4(0.0f, 0.5f, 0.65f, 0.25f));
        ImGui::PushStyleColor(ImGuiCol_ButtonActive,  ImVec4(0.0f, 0.6f, 0.80f, 0.40f));
        ImGui::PushStyleVar(ImGuiStyleVar_FrameRounding, 0.0f);

        char label[64];
        snprintf(label, sizeof(label), "%s %s##tab%d", tabs[i].icon, tabs[i].label, i);
        if (ImGui::Button(label, ImVec2(TAB_W, TOPBAR_H - 6.0f)))
          Settings::Tab = tabs[i].id;

        ImGui::PopStyleVar();
        ImGui::PopStyleColor(4);
      }

      // âââââââââââââââââââââââââââââââââââââââââââââââââââââ
      //  CONTENT AREA  (below tab bar, left of sidebar)
      // âââââââââââââââââââââââââââââââââââââââââââââââââââââ
      float contentTop = HEADER_H + TOPBAR_H + 4.0f;
      float contentH   = MH - contentTop - 4.0f;

      ImGui::SetCursorPos(ImVec2(8.0f, contentTop));
      ImGui::BeginChild("##knt_content", ImVec2(CONTENT_W - 4.0f, contentH),
                        false, ImGuiWindowFlags_NoScrollbar);
      ImGui::SetWindowFontScale(0.95f);

      // ââ TAB 1 : HOME âââââââââââââââââââââââââââââââââââââ
      if (Settings::Tab == 1) {
        std::string namedv = [[UIDevice currentDevice] name].UTF8String;
        NSDate *now = [NSDate date];
        NSDateFormatter *fmt = [[NSDateFormatter alloc] init];
        [fmt setDateFormat:@"dd-MM-yyyy  HH:mm:ss"];
        NSString *dateString = [fmt stringFromDate:now];
        NSString *bundleID = [[NSBundle mainBundle] bundleIdentifier];

        // Welcome banner
        ImGui::PushStyleColor(ImGuiCol_ChildBg, ImVec4(0.0f, 0.20f, 0.28f, 0.55f));
        ImGui::PushStyleVar(ImGuiStyleVar_ChildRounding, 4.0f);
        ImGui::BeginChild("##home_banner", ImVec2(0, 48), true);
        ImGui::SetCursorPosY(ImGui::GetCursorPosY() + 4.0f);
        ImGui::PushStyleColor(ImGuiCol_Text, ImVec4(0.0f, 0.95f, 1.0f, 1.0f));
        ImGui::SetWindowFontScale(1.1f);
        ImGui::Text(ICON_FA_HOME "  WELCOME TO KENTOS HACKS");
        ImGui::SetWindowFontScale(0.95f);
        ImGui::PopStyleColor();
        ImGui::EndChild();
        ImGui::PopStyleVar();
        ImGui::PopStyleColor();

        ImGui::Spacing();
        ImGui::Separator();
        ImGui::Spacing();

        // Two-column info grid
        ImGui::Columns(2, "##info_cols", false);
        ImGui::SetColumnWidth(0, CONTENT_W * 0.52f);

        auto InfoRow = [](const char *key, const char *val, ImVec4 valCol) {
          ImGui::PushStyleColor(ImGuiCol_Text, ImVec4(0.50f, 0.60f, 0.65f, 1.0f));
          ImGui::Text("%s", key);
          ImGui::PopStyleColor();
          ImGui::SameLine(90);
          ImGui::PushStyleColor(ImGuiCol_Text, valCol);
          ImGui::Text("%s", val);
          ImGui::PopStyleColor();
        };

        InfoRow("DEVICE",  namedv.c_str(),      ImVec4(0.85f, 0.90f, 0.95f, 1.0f));
        InfoRow("BUNDLE",  bundleID ? [bundleID UTF8String] : "n/a",
                                               ImVec4(0.60f, 0.70f, 0.80f, 1.0f));
        InfoRow("STATUS",  isJailbroken() ? "JAILBROKEN" : "ROOTLESS",
                           isJailbroken() ? ImVec4(1.0f, 0.30f, 0.30f, 1.0f)
                                          : ImVec4(0.20f, 0.95f, 0.50f, 1.0f));

        ImGui::NextColumn();

        char fpsBuf[32]; snprintf(fpsBuf, sizeof(fpsBuf), "%.1f  FPS", ImGui::GetIO().Framerate);
        InfoRow("FPS",   fpsBuf,            ImVec4(0.20f, 0.95f, 0.50f, 1.0f));
        InfoRow("DATE",  [dateString UTF8String], ImVec4(0.75f, 0.80f, 0.90f, 1.0f));

        ImGui::Columns(1);
        ImGui::Spacing();
        ImGui::Separator();
        ImGui::Spacing();

        // Quick-nav buttons
        const float qbW = (CONTENT_W - 40.0f) / 4.0f;
        ImGui::PushStyleVar(ImGuiStyleVar_FrameRounding, 5.0f);
        struct { const char *ic; const char *lbl; int t; ImVec4 col; } qb[] = {
          { ICON_FA_EYE,        "VISUAL", 2, ImVec4(0.00f, 0.50f, 0.65f, 0.90f) },
          { ICON_FA_CROSSHAIRS, "AIMBOT", 3, ImVec4(0.55f, 0.05f, 0.05f, 0.90f) },
          { ICON_FA_COG,        "MISC",   4, ImVec4(0.10f, 0.35f, 0.15f, 0.90f) },
          { ICON_FA_MAGIC,      "SKIN",   5, ImVec4(0.30f, 0.05f, 0.50f, 0.90f) },
        };
        for (int i = 0; i < 4; i++) {
          ImGui::PushStyleColor(ImGuiCol_Button,        qb[i].col);
          ImGui::PushStyleColor(ImGuiCol_ButtonHovered,
            ImVec4(qb[i].col.x+0.15f, qb[i].col.y+0.15f, qb[i].col.z+0.15f, 1.0f));
          ImGui::PushStyleColor(ImGuiCol_ButtonActive,  ImVec4(0.0f, 0.85f, 1.0f, 1.0f));
          char lb[64]; snprintf(lb, sizeof(lb), "%s\n%s##qb%d", qb[i].ic, qb[i].lbl, i);
          if (ImGui::Button(lb, ImVec2(qbW, 50.0f))) Settings::Tab = qb[i].t;
          ImGui::PopStyleColor(3);
          if (i < 3) ImGui::SameLine();
        }
        ImGui::PopStyleVar();
      }

      // ââ TAB 2 : VISUAL âââââââââââââââââââââââââââââââââââ
      else if (Settings::Tab == 2) {
        ImGui::PushStyleColor(ImGuiCol_Text, ImVec4(0.0f, 0.95f, 1.0f, 1.0f));
        ImGui::Text(ICON_FA_EYE "  ESP / VISUAL SETTINGS");
        ImGui::PopStyleColor();
        ImGui::Separator(); ImGui::Spacing();

        // Master toggle
        ImGui::PushStyleColor(ImGuiCol_CheckMark, ImVec4(0.0f, 1.0f, 1.0f, 1.0f));
        if (ImGui::Checkbox("PLAYER ESP", &ESPPlayer))
          configManager::putBoolean(config, "playerSwitch", "esp", ESPPlayer);
        ImGui::PopStyleColor();

        if (ESPPlayer) {
          ImGui::Spacing();
          ImGui::PushStyleColor(ImGuiCol_ChildBg, ImVec4(0.04f, 0.10f, 0.18f, 0.80f));
          ImGui::PushStyleVar(ImGuiStyleVar_ChildRounding, 4.0f);
          ImGui::BeginChild("##esp_opts", ImVec2(0, 0), true);

          const float col2w = ImGui::GetContentRegionAvail().x * 0.5f;
          ImGui::Columns(2, "##esp2col", false);
          ImGui::SetColumnWidth(0, col2w);

          auto EspCB = [&](const char *lbl, bool &val, const char *sec, const char *key) {
            if (ImGui::Checkbox(lbl, &val))
              configManager::putBoolean(config, sec, key, val);
          };

          EspCB("LINE",       Config.ESPMenu.Line,     "playerSwitch", "line");
          EspCB("HEALTH BAR", Config.ESPMenu.Health,   "playerSwitch", "health");
          EspCB("SKELETON",   Config.ESPMenu.Skeleton, "playerSwitch", "bone");
          EspCB("TEAM  ID",   Config.ESPMenu.TeamID,   "playerSwitch", "teamid");
          EspCB("ALERT 360",  Config.ESPMenu.Alert,    "playerSwitch", "radar360");

          ImGui::NextColumn();

          EspCB("BOX",        Config.ESPMenu.Box,      "playerSwitch", "box");
          EspCB("NAME",       Config.ESPMenu.Name,     "playerSwitch", "name");
          EspCB("DISTANCE",   Config.ESPMenu.Distance, "playerSwitch", "distance");
          EspCB("WEAPON",     Config.ESPMenu.Weapon,   "playerSwitch", "status");
          EspCB("HIDE BOT",   Config.ESPMenu.HideBot,  "playerSwitch", "ignorebot");

          ImGui::Columns(1);
          ImGui::Spacing();
          if (ImGui::SliderFloat("ALERT RADIUS", &alphawarring, 40.0f, 360.0f, "%.0f"))
            configManager::putFloat(config, "playerSwitch", "radius", alphawarring);

          ImGui::EndChild();
          ImGui::PopStyleVar();
          ImGui::PopStyleColor();
        }
      }

      // ââ TAB 3 : AIMBOT âââââââââââââââââââââââââââââââââââ
      else if (Settings::Tab == 3) {
        ImGui::PushStyleColor(ImGuiCol_Text, ImVec4(1.0f, 0.25f, 0.25f, 1.0f));
        ImGui::Text(ICON_FA_CROSSHAIRS "  AIMBOT SETTINGS");
        ImGui::PopStyleColor();
        ImGui::Separator(); ImGui::Spacing();

        ImGui::PushStyleColor(ImGuiCol_CheckMark, ImVec4(1.0f, 0.25f, 0.25f, 1.0f));
        if (ImGui::Checkbox("ENABLE AIMBOT", &preferences.Config.SilentAim.AimBot))
          configManager::putBoolean(config, "SilentAim", "AimBot",
                                    preferences.Config.SilentAim.AimBot);
        ImGui::PopStyleColor();

        if (preferences.Config.SilentAim.AimBot) {
          ImGui::SameLine(200);
          if (ImGui::Checkbox("SHOW FOV", &ShowFov))
            configManager::putBoolean(config, "SilentAim", "ShowFov", ShowFov);

          ImGui::PushStyleColor(ImGuiCol_ChildBg, ImVec4(0.07f, 0.06f, 0.08f, 0.80f));
          ImGui::PushStyleVar(ImGuiStyleVar_ChildRounding, 4.0f);
          ImGui::BeginChild("##aim_opts", ImVec2(0, 0), true);

          ImGui::Columns(2, "##aim2col", false);

          if (ImGui::Checkbox("IGNORE KNOCKED", &preferences.Config.SilentAim.IgnoreKnocked))
            configManager::putBoolean(config, "SilentAim", "IgnoreKnocked",
                                      preferences.Config.SilentAim.IgnoreKnocked);
          if (ImGui::Checkbox("IGNORE BOT",    &preferences.Config.SilentAim.IgnoreBot))
            configManager::putBoolean(config, "SilentAim", "IgnoreBot",
                                      preferences.Config.SilentAim.IgnoreBot);

          ImGui::NextColumn();
          ImGui::TextDisabled("VISIBILITY CHECK");
          ImGui::Columns(1);

          ImGui::Spacing();
          const char *modeList[] = {"AIM LOOK","FIRE","SCOPE","FIRE+SCOPE","AUTO"};
          if (ImGui::Combo("MODE", &chedoaim, modeList, IM_ARRAYSIZE(modeList)))
            configManager::putInteger(config, "SilentAim", "AimMode", chedoaim);

          const char *tgtList[] = {"HEAD","NECK","BODY","BELLY"};
          if (ImGui::Combo("TARGET", &Istargets, tgtList, IM_ARRAYSIZE(tgtList)))
            configManager::putInteger(config, "SilentAim", "AimTarget", Istargets);

          const char *spdList[] = {"SAFE","SLOW","MEDIUM","FAST","RICK"};
          if (ImGui::Combo("SPEED", &smoothIndex, spdList, IM_ARRAYSIZE(spdList))) {
            float speeds[] = {15.0f, 10.0f, 7.0f, 3.0f, 2.0f};
            AimBotSpeed = speeds[smoothIndex];
            configManager::putInteger(config, "SilentAim", "SmoothIndex", smoothIndex);
            configManager::putFloat(config, "SilentAim", "Smooth", AimBotSpeed);
          }

          ImGui::Spacing();
          if (ShowFov)
            if (ImGui::SliderFloat("FOV", &preferences.Config.SilentAim.Fov, 0.0f, 500.0f, "%.0f"))
              configManager::putFloat(config, "SilentAim", "FovValue", preferences.Config.SilentAim.Fov);

          if (ImGui::SliderFloat("DISTANCE", &AimBotDistance, 0.0f, 300.0f, "%.0f"))
            configManager::putFloat(config, "SilentAim", "Distance", AimBotDistance);

          if (ImGui::SliderFloat("RECOIL", &IsAimBotRecc, 0.0f, 3.0f, "%.2f"))
            configManager::putFloat(config, "SilentAim", "Recoil", IsAimBotRecc);

          ImGui::EndChild();
          ImGui::PopStyleVar();
          ImGui::PopStyleColor();
        }
      }

      // ââ TAB 4 : MISC âââââââââââââââââââââââââââââââââââââ
      else if (Settings::Tab == 4) {
        ImGui::PushStyleColor(ImGuiCol_Text, ImVec4(0.30f, 0.95f, 0.55f, 1.0f));
        ImGui::Text(ICON_FA_COG "  MISC / SYSTEM");
        ImGui::PopStyleColor();
        ImGui::Separator(); ImGui::Spacing();

        ImGui::PushStyleColor(ImGuiCol_ChildBg, ImVec4(0.04f, 0.10f, 0.08f, 0.75f));
        ImGui::PushStyleVar(ImGuiStyleVar_ChildRounding, 4.0f);
        ImGui::BeginChild("##misc_opts", ImVec2(0, 0), true);

        if (ImGui::Checkbox("IPAD VIEW  (Wide FOV)", &WideView))
          configManager::putBoolean(config, "modSwitch", "wideview", WideView);
        if (WideView) {
          ImGui::PushItemWidth(200);
          if (ImGui::SliderInt("TPP WIDTH", &WideValue, 50, 150))
            configManager::putInteger(config, "modSwitch", "widevalue", WideValue);
          ImGui::PopItemWidth();
        }

        ImGui::EndChild();
        ImGui::PopStyleVar();
        ImGui::PopStyleColor();
      }

      // ââ TAB 5 : SKIN âââââââââââââââââââââââââââââââââââââ
      else if (Settings::Tab == 5) {
        ImGui::PushStyleColor(ImGuiCol_Text, ImVec4(0.80f, 0.40f, 1.0f, 1.0f));
        ImGui::Text(ICON_FA_MAGIC "  MOD SKIN");
        ImGui::PopStyleColor();
        ImGui::Separator(); ImGui::Spacing();

        if (ImGui::Checkbox("MOD SKIN", &ModSkinn))
          configManager::putBoolean(config, "modSwitch", "skin", ModSkinn);
        ImGui::SameLine(160);
        if (ImGui::Checkbox("KILL MSG", &KillMessage))
          configManager::putBoolean(config, "modSwitch", "killmsg", KillMessage);
        ImGui::SameLine(300);
        if (ImGui::Checkbox("DEAD BOX", &DeadBox))
          configManager::putBoolean(config, "modSwitch", "deadbox", DeadBox);

        if (ModSkinn || DeadBox || KillMessage) {
          ImGui::Spacing();

          // Sub-tab buttons
          float sbW = (CONTENT_W - 36.0f) / 3.0f;
          ImGui::PushStyleVar(ImGuiStyleVar_FrameRounding, 4.0f);
          struct { const char *l; int t; ImVec4 c; } sb[] = {
            { ICON_FA_USER    " PLAYER",  1, ImVec4(0.00f, 0.35f, 0.55f, 0.90f) },
            { ICON_FA_WRENCH  " WEAPON",  2, ImVec4(0.45f, 0.20f, 0.00f, 0.90f) },
            { ICON_FA_CAR     " VEHICLE", 3, ImVec4(0.10f, 0.30f, 0.10f, 0.90f) },
          };
          for (int i = 0; i < 3; i++) {
            bool act = (Setting::Tabs == sb[i].t);
            ImVec4 bc = act ? ImVec4(sb[i].c.x+0.18f, sb[i].c.y+0.18f, sb[i].c.z+0.18f, 1.0f) : sb[i].c;
            ImGui::PushStyleColor(ImGuiCol_Button,        bc);
            ImGui::PushStyleColor(ImGuiCol_ButtonHovered,
              ImVec4(bc.x+0.1f, bc.y+0.1f, bc.z+0.1f, 1.0f));
            ImGui::PushStyleColor(ImGuiCol_ButtonActive,  ImVec4(0.0f, 0.85f, 1.0f, 1.0f));
            if (ImGui::Button(sb[i].l, ImVec2(sbW, 28.0f))) Setting::Tabs = sb[i].t;
            ImGui::PopStyleColor(3);
            if (i < 2) ImGui::SameLine();
          }
          ImGui::PopStyleVar();
          ImGui::Spacing();

          ImGui::PushStyleColor(ImGuiCol_ChildBg, ImVec4(0.04f, 0.06f, 0.12f, 0.80f));
          ImGui::PushStyleVar(ImGuiStyleVar_ChildRounding, 4.0f);

          if (Setting::Tabs == 1) {
            ImGui::BeginChild("##skin_player", ImVec2(0, 0), true);
            auto SkinRow = [](const char *lbl, bool &tog, int &val) {
              ImGui::Checkbox(("###t_" + std::string(lbl)).c_str(), &tog);
              ImGui::SameLine();
              ImGui::InputInt(lbl, &val);
            };
            if (ImGui::InputInt("Outfit", &preferences.Config.Skin.XSuits)) {
              if (prevXSuits != preferences.Config.Skin.XSuits) {
                start = std::chrono::high_resolution_clock::now();
                callFunction = true; prevXSuits = preferences.Config.Skin.XSuits;
              }
            }
            ImGui::Checkbox("###face",  &preferences.Face);       ImGui::SameLine(); ImGui::InputInt("Face",      &preferences.Config.Skin.XSuits);
            ImGui::Checkbox("###bag",   &preferences.Bagg);       ImGui::SameLine(); ImGui::InputInt("Bag",       &preferences.bag);
            ImGui::Checkbox("###helm",  &preferences.Helmett);    ImGui::SameLine(); ImGui::InputInt("Helmet",    &preferences.helmet);
            ImGui::Checkbox("###emot",  &preferences.Emote);      ImGui::SameLine(); ImGui::InputInt("Emote",     &ModEmote1);
            ImGui::Checkbox("###para",  &preferences.Parachute);  ImGui::SameLine(); ImGui::InputInt("Parachute", &preferences.Config.Skin.Parachute);
            ImGui::EndChild();
          }
          else if (Setting::Tabs == 2) {
            ImGui::BeginChild("##skin_weapon", ImVec2(0, 0), true);
            ImGui::Checkbox("###m4",   &preferences.M416);  ImGui::SameLine(); ImGui::InputInt("M416",     &preferences.Config.Skin.M416);
            ImGui::Checkbox("###akm",  &preferences.AKM);   ImGui::SameLine(); ImGui::InputInt("AKM",      &preferences.Config.Skin.AKM);
            ImGui::Checkbox("###scar", &preferences.SCARL);  ImGui::SameLine(); ImGui::InputInt("SCAR-L",   &preferences.Config.Skin.Scar);
            ImGui::Checkbox("###m762", &preferences.M762);  ImGui::SameLine(); ImGui::InputInt("M762",     &preferences.Config.Skin.M762);
            ImGui::Checkbox("###grz",  &preferences.GROZA);  ImGui::SameLine(); ImGui::InputInt("GROZA",    &preferences.Config.Skin.Groza);
            ImGui::Checkbox("###aug",  &preferences.AUG);   ImGui::SameLine(); ImGui::InputInt("AUG",      &preferences.Config.Skin.AUG);
            ImGui::Checkbox("###m16",  &preferences.M16);   ImGui::SameLine(); ImGui::InputInt("M16A4",    &preferences.Config.Skin.M16A4);
            ImGui::Checkbox("###ace",  &preferences.ACE32); ImGui::SameLine(); ImGui::InputInt("ACE32",    &preferences.Config.Skin.ACE32);
            ImGui::Checkbox("###kar",  &preferences.KAR98); ImGui::SameLine(); ImGui::InputInt("Kar98-k",  &preferences.Config.Skin.K98);
            ImGui::Checkbox("###m24",  &preferences.M24);   ImGui::SameLine(); ImGui::InputInt("M24",      &preferences.Config.Skin.M24);
            ImGui::Checkbox("###awm",  &preferences.AWM);   ImGui::SameLine(); ImGui::InputInt("AWM",      &preferences.Config.Skin.AWM);
            ImGui::Checkbox("###dp28", &preferences.DP28);  ImGui::SameLine(); ImGui::InputInt("DP-28",    &preferences.Config.Skin.DP28);
            ImGui::Checkbox("###m249", &preferences.M249);  ImGui::SameLine(); ImGui::InputInt("M249",     &preferences.Config.Skin.M249);
            ImGui::Checkbox("###uzi",  &preferences.UZI);   ImGui::SameLine(); ImGui::InputInt("UZI",      &preferences.Config.Skin.UZI);
            ImGui::Checkbox("###ump",  &preferences.UMP);   ImGui::SameLine(); ImGui::InputInt("UMP",      &preferences.Config.Skin.UMP);
            ImGui::Checkbox("###tmps", &preferences.TOMMY); ImGui::SameLine(); ImGui::InputInt("Thompson", &preferences.Config.Skin.Thompson);
            ImGui::Checkbox("###vec",  &preferences.VECTOR);ImGui::SameLine(); ImGui::InputInt("Vector",   &preferences.Config.Skin.Vector);
            ImGui::Checkbox("###biz",  &preferences.BIZON); ImGui::SameLine(); ImGui::InputInt("Bizon",    &preferences.Config.Skin.Bizon);
            ImGui::Checkbox("###pan",  &preferences.PAN);   ImGui::SameLine(); ImGui::InputInt("Pan",      &preferences.Config.Skin.Pan);
            ImGui::EndChild();
          }
          else if (Setting::Tabs == 3) {
            ImGui::BeginChild("##skin_vehicle", ImVec2(0, 0), true);
            ImGui::Checkbox("###dac",  &preferences.Dacia);   ImGui::SameLine(); ImGui::InputInt("Dacia",    &preferences.Config.Skin.Dacia);
            ImGui::Checkbox("###crb",  &preferences.CoupeRB); ImGui::SameLine(); ImGui::InputInt("Coupe RB",&preferences.Config.Skin.CoupeRP);
            ImGui::Checkbox("###uaz",  &preferences.UAZ);     ImGui::SameLine(); ImGui::InputInt("UAZ",      &preferences.Config.Skin.UAZ);
            ImGui::Checkbox("###moto", &preferences.Moto);    ImGui::SameLine(); ImGui::InputInt("MotoBike", &preferences.Config.Skin.Moto);
            ImGui::Checkbox("###bf",   &preferences.BigFoot); ImGui::SameLine(); ImGui::InputInt("BigFoot",  &preferences.Config.Skin.Bigfoot);
            ImGui::Checkbox("###mir",  &preferences.Mirado);  ImGui::SameLine(); ImGui::InputInt("Mirado",   &preferences.Config.Skin.Mirado);
            ImGui::Checkbox("###bug",  &preferences.Buggy);   ImGui::SameLine(); ImGui::InputInt("Buggy",    &preferences.Config.Skin.Buggy);
            ImGui::Checkbox("###mbus", &preferences.MiniBus); ImGui::SameLine(); ImGui::InputInt("MiniBus",  &preferences.Config.Skin.MiniBus);
            ImGui::Checkbox("###boat", &preferences.Boat);    ImGui::SameLine(); ImGui::InputInt("PG-117",   &preferences.Config.Skin.Boat);
            ImGui::EndChild();
          }

          ImGui::PopStyleVar();
          ImGui::PopStyleColor();
        }
      }

      ImGui::SetWindowFontScale(1.0f);
      ImGui::EndChild();  // ##knt_content

      // âââââââââââââââââââââââââââââââââââââââââââââââââââââ
      //  RIGHT SIDEBAR
      // âââââââââââââââââââââââââââââââââââââââââââââââââââââ
      float sideX = MW - SIDEBAR_W;
      float sideTop = HEADER_H;

      // sidebar background
      {
        ImVec2 sa = ImVec2(wpos.x + sideX, wpos.y + sideTop);
        ImVec2 sb2 = ImVec2(wpos.x + MW,   wpos.y + MH);
        dl->AddRectFilled(sa, sb2, IM_COL32(4, 7, 16, 245));
        dl->AddLine(sa, ImVec2(sa.x, sb2.y), IM_COL32(0, 100, 130, 90), 1.0f);
      }

      ImGui::SetCursorPos(ImVec2(sideX + 8.0f, sideTop + 6.0f));
      ImGui::BeginChild("##knt_sidebar", ImVec2(SIDEBAR_W - 10.0f, MH - sideTop - 6.0f),
                        false, ImGuiWindowFlags_NoScrollbar);
      ImGui::SetWindowFontScale(0.88f);

      // Sidebar header
      ImGui::PushStyleColor(ImGuiCol_Text, ImVec4(0.0f, 0.8f, 1.0f, 1.0f));
      ImGui::Text(ICON_FA_CROSSHAIRS "  QUICK INFO");
      ImGui::PopStyleColor();

      // Neon divider
      {
        ImVec2 d1 = ImGui::GetCursorScreenPos();
        ImVec2 d2 = ImVec2(d1.x + SIDEBAR_W - 20.0f, d1.y + 1.0f);
        ImGui::GetWindowDrawList()->AddRectFilledMultiColor(d1, d2,
          IM_COL32(0, 200, 255, 0), IM_COL32(0, 200, 255, 180),
          IM_COL32(0, 200, 255, 0), IM_COL32(0, 200, 255, 180));
        ImGui::Dummy(ImVec2(0, 3));
      }

      // FPS meter
      float fps = ImGui::GetIO().Framerate;
      ImVec4 fpsc = fps > 55 ? ImVec4(0.2f,0.95f,0.5f,1.f)
                  : fps > 30 ? ImVec4(1.0f,0.80f,0.0f,1.f)
                             : ImVec4(1.0f,0.25f,0.25f,1.f);
      ImGui::PushStyleColor(ImGuiCol_Text, ImVec4(0.5f, 0.55f, 0.6f, 1.0f));
      ImGui::Text("FPS");
      ImGui::PopStyleColor();
      ImGui::SameLine(40);
      ImGui::PushStyleColor(ImGuiCol_Text, fpsc);
      ImGui::Text("%.0f", fps);
      ImGui::PopStyleColor();
      ImGui::Spacing();

      // Status rows
      auto SideRow = [](const char *k, bool val) {
        ImGui::PushStyleColor(ImGuiCol_Text, ImVec4(0.45f, 0.50f, 0.56f, 1.0f));
        ImGui::Text("%s", k);
        ImGui::PopStyleColor();
        ImGui::SameLine(55);
        ImGui::PushStyleColor(ImGuiCol_Text, val ? ImVec4(0.2f,0.95f,0.5f,1.f)
                                                  : ImVec4(0.5f,0.5f,0.5f,0.7f));
        ImGui::Text("%s", val ? " ON" : "OFF");
        ImGui::PopStyleColor();
      };
      SideRow("ESP",    ESPPlayer);
      SideRow("AIM",    preferences.Config.SilentAim.AimBot);
      SideRow("SKIN",   ModSkinn);
      SideRow("WIDE",   WideView);
      ImGui::Spacing();

      // Tab image (visual/aimbot/misc/skin)
      {
        static id<MTLTexture> tex_visual = nil, tex_aimbot = nil,
                              tex_misc = nil,   tex_skin  = nil;
        id<MTLTexture> cur = nil;
        if      (Settings::Tab == 2) { if (!tex_visual) tex_visual = CreateTextureFromMemory(self.device, img_visual_data, sizeof(img_visual_data)); cur = tex_visual; }
        else if (Settings::Tab == 3) { if (!tex_aimbot) tex_aimbot = CreateTextureFromMemory(self.device, img_aimbot_data, sizeof(img_aimbot_data)); cur = tex_aimbot; }
        else if (Settings::Tab == 4) { if (!tex_misc)   tex_misc   = CreateTextureFromMemory(self.device, img_misc_data,   sizeof(img_misc_data));   cur = tex_misc;   }
        else if (Settings::Tab == 5) { if (!tex_skin)   tex_skin   = CreateTextureFromMemory(self.device, img_skin_data,   sizeof(img_skin_data));   cur = tex_skin;   }

        if (cur) {
          float availH = ImGui::GetContentRegionAvail().y - 4.0f;
          float imgW   = SIDEBAR_W - 20.0f;
          float imgH   = std::min(availH, imgW);
          ImVec2 p = ImGui::GetCursorScreenPos();
          ImGui::GetWindowDrawList()->AddImageRounded(
            (__bridge void *)cur, p,
            ImVec2(p.x + imgW, p.y + imgH),
            ImVec2(0, 0), ImVec2(1, 1),
            IM_COL32(200, 230, 255, 220), 6.0f);
          ImGui::Dummy(ImVec2(imgW, imgH));
        }
      }

      ImGui::SetWindowFontScale(1.0f);
      ImGui::EndChild();  // ##knt_sidebar

      ImGui::PopStyleVar(2);
      ImGui::End();
    }

    ImGui::Render();
    ImDrawData *draw_data = ImGui::GetDrawData();
    ImGui_ImplMetal_RenderDrawData(draw_data, commandBuffer, renderEncoder);

    [renderEncoder popDebugGroup];
    [renderEncoder endEncoding];

    [commandBuffer presentDrawable:view.currentDrawable];
  }

  [commandBuffer commit];
}

- (void)readIniConfig {
  ModSkinn = configManager::readBoolean(config, "modSwitch", "skin", false);
  KillMessage =
      configManager::readBoolean(config, "modSwitch", "killmsg", false);
  DeadBox = configManager::readBoolean(config, "modSwitch", "deadbox", false);
  ESPPlayer = configManager::readBoolean(config, "playerSwitch", "esp", false);
  Config.ESPMenu.HideBot =
      configManager::readBoolean(config, "playerSwitch", "ignorebot", false);
  Config.ESPMenu.Name =
      configManager::readBoolean(config, "playerSwitch", "name", false);
  Config.ESPMenu.Health =
      configManager::readBoolean(config, "playerSwitch", "health", false);
  Config.ESPMenu.Skeleton =
      configManager::readBoolean(config, "playerSwitch", "bone", false);
  Config.ESPMenu.Distance =
      configManager::readBoolean(config, "playerSwitch", "distance", false);
  Config.ESPMenu.TeamID =
      configManager::readBoolean(config, "playerSwitch", "teamid", false);
  Config.ESPMenu.Box =
      configManager::readBoolean(config, "playerSwitch", "box", false);
  Config.ESPMenu.Line =
      configManager::readBoolean(config, "playerSwitch", "line", false);
  Config.ESPMenu.Weapon =
      configManager::readBoolean(config, "playerSwitch", "status", false);
  Config.ESPMenu.Alert =
      configManager::readBoolean(config, "playerSwitch", "radar360", false);

  preferences.Config.SilentAim.AimBot =
      configManager::readBoolean(config, "SilentAim", "AimBot", false);
  ShowFov = configManager::readBoolean(config, "SilentAim", "ShowFov", false);
  preferences.Config.SilentAim.IgnoreKnocked =
      configManager::readBoolean(config, "SilentAim", "IgnoreKnocked", false);
  preferences.Config.SilentAim.IgnoreBot =
      configManager::readBoolean(config, "SilentAim", "IgnoreBot", false);
  chedoaim = configManager::readInteger(config, "SilentAim", "AimMode", 0);
  Istargets = configManager::readInteger(config, "SilentAim", "AimTarget", 0);
  preferences.Config.SilentAim.Fov =
      configManager::readFloat(config, "SilentAim", "FovValue", 200.0f);
  AimBotDistance =
      configManager::readFloat(config, "SilentAim", "Distance", 150.0f);
  IsAimBotRecc = configManager::readFloat(config, "SilentAim", "Recoil", 1.0f);
  smoothIndex =
      configManager::readInteger(config, "SilentAim", "SmoothIndex", 2);

  switch (smoothIndex) {
  case 0:
    AimBotSpeed = 15.0f;
    break;
  case 1:
    AimBotSpeed = 10.0f;
    break;
  case 2:
    AimBotSpeed = 7.0f;
    break;
  case 3:
    AimBotSpeed = 3.0f;
    break;
  case 4:
    AimBotSpeed = 2.0f;
    break;
  }

  WideView = configManager::readBoolean(config, "modSwitch", "wideview", false);
  WideValue = configManager::readInteger(config, "modSwitch", "widevalue", 100);

  alphawarring =
      configManager::readFloat(config, "playerSwitch", "radius", 40.0f);
}

- (void)mtkView:(MTKView *)view drawableSizeWillChange:(CGSize)size {
}

#pragma mark - Interaction

- (void)updateIOWithTouchEvent:(UIEvent *)event {
  UITouch *anyTouch = event.allTouches.anyObject;
  CGPoint touchLocation = [anyTouch locationInView:self.view];
  ImGuiIO &io = ImGui::GetIO();
  io.MousePos = ImVec2(touchLocation.x, touchLocation.y);

  BOOL hasActiveTouch = NO;
  for (UITouch *touch in event.allTouches) {
    if (touch.phase != UITouchPhaseEnded &&
        touch.phase != UITouchPhaseCancelled) {
      hasActiveTouch = YES;
      break;
    }
  }
  io.MouseDown[0] = hasActiveTouch;
}

- (void)touchesBegan:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
  [self updateIOWithTouchEvent:event];
}

- (void)touchesMoved:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
  [self updateIOWithTouchEvent:event];
}

- (void)touchesCancelled:(NSSet<UITouch *> *)touches
               withEvent:(UIEvent *)event {
  [self updateIOWithTouchEvent:event];
}

- (void)touchesEnded:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
  [self updateIOWithTouchEvent:event];
}

#pragma esp                                                                    \
    method-- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- --

typedef uintptr_t kaddr;
using namespace std;
using namespace SDK;

string encryptDecrypt(string toEncrypt) {
  char key[3] = {'K', 'C', 'Q'}; // Any chars will work, in an array of any size
  string output = toEncrypt;
  for (int i = 0; i < toEncrypt.size(); i++)
    output[i] = toEncrypt[i] ^ key[i % (sizeof(key) / sizeof(char))];
  return output;
}

kaddr getRealOffset(kaddr offset) {
  return (unsigned long)Get_module_base() + offset;
}
long obbbbl() { // GUObject

  NSDictionary *infoDictionary = [[NSBundle mainBundle] infoDictionary];
  NSString *BundID = [infoDictionary objectForKey:@"CFBundleIdentifier"];
  if ([BundID containsString:@"com.tencent.ig"]) {
    return getRealOffset(0x10A5D9D50);
  }
  if ([BundID containsString:@"pubg.krmobile"]) {
    return getRealOffset(0x10A6913D0);
  }
  if ([BundID containsString:@"rekoo"]) {
    return getRealOffset(0x10A66C350);
  }
  if ([BundID containsString:@"vn.vng.pubgmobile"]) {
    return getRealOffset(0x109E33F50);
  }
  if ([BundID containsString:@"imobile"]) {
    return getRealOffset(0x1095B72D0);
  }
  return false;
};

UWorld *GEWorld;
int GWorldNum = 0;
TUObjectArray gobjects;
UWorld *GetFullWorld() {
  if (GWorldNum == 0) {
    gobjects = UObject::GUObjectArray->ObjObjects;
    for (int i = 0; i < gobjects.Num(); i++)
      if (auto obj = gobjects.GetByIndex(i)) {
        if (obj->IsA(UEngine::StaticClass())) {
          auto GEngine = (UEngine *)obj;
          if (GEngine) {
            auto ViewPort = GEngine->GameViewport;
            if (ViewPort) {
              GEWorld = ViewPort->World;
              GWorldNum = i;
              return ViewPort->World;
            }
          }
        }
      }
  } else {
    auto GEngine = (UEngine *)(gobjects.GetByIndex(GWorldNum));
    if (GEngine) {
      auto ViewPort = GEngine->GameViewport;
      if (ViewPort) {
        GEWorld = ViewPort->World;
        return ViewPort->World;
      }
    }
  }
  return 0;
}

TNameEntryArray *GetGNames() { // GName Fun
  NSDictionary *infoDictionary = [[NSBundle mainBundle] infoDictionary];
  NSString *BundID = [infoDictionary objectForKey:@"CFBundleIdentifier"];
  if ([BundID containsString:@"com.tencent.ig"]) {
    return ((TNameEntryArray * (*)())((unsigned long)Get_module_base() +
                                      0x104D53FD4))();
  }
  if ([BundID containsString:@"pubg.krmobile"]) {
    return ((TNameEntryArray * (*)())((unsigned long)Get_module_base() +
                                      0x104E2D1C0))();
  }
  if ([BundID containsString:@"rekoo"]) {
    return ((TNameEntryArray * (*)())((unsigned long)Get_module_base() +
                                      0x104E02D90))();
  }
  if ([BundID containsString:@"vn.vng.pubgmobile"]) {
    return ((TNameEntryArray * (*)())((unsigned long)Get_module_base() +
                                      0x104A35D60))();
  }
  if ([BundID containsString:@"imobile"]) {
    return ((TNameEntryArray * (*)())((unsigned long)Get_module_base() +
                                      0x10426CD48))();
  }
  return 0;
}

std::vector<AActor *> getActors() {
  auto World = GetFullWorld();
  if (!World)
    return std::vector<AActor *>();

  auto PersistentLevel = World->PersistentLevel;
  if (!PersistentLevel)
    return std::vector<AActor *>();

  auto Actors = *(TArray<AActor *> *)((uintptr_t)PersistentLevel + 0xA0);

  std::vector<AActor *> actors;
  for (int i = 0; i < Actors.Num(); i++) {
    auto Actor = Actors[i];
    if (Actor) {
      actors.push_back(Actor);
    }
  }
  return actors;
}
template <class T> void GetAllActors(std::vector<T *> &Actors) {
  UGameplayStatics *gGameplayStatics =
      (UGameplayStatics *)gGameplayStatics->StaticClass();
  auto GWorld = GetFullWorld();
  if (GWorld) {
    TArray<AActor *> Actors2;
    gGameplayStatics->GetAllActorsOfClass((UObject *)GWorld, T::StaticClass(),
                                          &Actors2);
    for (int i = 0; i < Actors2.Num(); i++) {
      Actors.push_back((T *)Actors2[i]);
    }
  }
}

FVector GetBoneLocationByName(ASTExtraPlayerCharacter *Actor,
                              const struct FName BoneName) {
  return Actor->GetBonePos(BoneName, FVector());
}

#define TSL_FONT_DEFAULT_SIZE 20
static UFont *robotoFont = 0, *robotoTinyFont = 0, *tslFont = 0;

void DrawOutlinedText(AHUD *HUD, FString Text, FVector2D Pos,
                      FLinearColor Color, FLinearColor OutlineColor,
                      bool isCenter = false) {
  UCanvas *Canvas = HUD->Canvas;
  Canvas->K2_DrawText(tslFont, Text, Pos, Color, 1.f, {}, {}, isCenter,
                      isCenter, true, OutlineColor);
}

void DrawTextcan(AHUD *HUD, FString Text, FVector2D Pos, FLinearColor Color,
                 FLinearColor OutlineColor, bool isCenter = true) {
  UCanvas *Canvas = HUD->Canvas;
  Canvas->K2_DrawText(tslFont, Text, Pos, Color, 1.f, {}, {}, isCenter,
                      isCenter, true, OutlineColor);
}

void *LoadFont() {
  while (!robotoFont || !robotoTinyFont || !tslFont) {
    tslFont = UObject::FindObject<UFont>("Font TSLFont.TSLFont");
    robotoFont = UObject::FindObject<UFont>("Font Roboto.Roboto");
    robotoTinyFont = UObject::FindObject<UFont>("Font RobotoTiny.RobotoTiny");
    sleep(1);
  }
  return 0;
}

ASTExtraPlayerController *g_PlayerController;
ASTExtraPlayerCharacter *g_LocalPlayer;
struct FLinearColor visCol;
#define COLOR_WHITE FLinearColor(1.f, 1.f, 1.f, 1.f)
#define COLOR_GREEN FLinearColor(0, 0.5f, 0, 1.f)
#define COLOR_BLACK FLinearColor(0, 0, 0, 1.f)
#define COLOR_RED FLinearColor(1.f, 0, 0, 1.f)
#define COLOR_BLACKHP FLinearColor(0, 0, 0, 0.5f)
#define COLOR_YELLOW FLinearColor(1.f, 1.f, 0, 1.f)
#define COLOR_LIME FLinearColor(0, 1.f, 0, 1.f)
#define COLOR_YELLOWHP FLinearColor(1.f, 1.f, 0, 0.5f)

FVector2D WorldToRadar(float Yaw, FVector Origin, FVector LocalOrigin,
                       float PosX, float PosY, FVector Size, bool &outbuff) {
  bool flag = false;
  double num = (double)Yaw;
  double num2 = num * 0.017453292519943295;
  float num3 = (float)std::cos(num2);
  float num4 = (float)std::sin(num2);
  float num5 = Origin.X - LocalOrigin.X;
  float num6 = Origin.Y - LocalOrigin.Y;
  FVector2D vector;
  vector.X = (num6 * num3 - num5 * num4) / 150.f;
  vector.Y = (num5 * num3 + num6 * num4) / 150.f;
  FVector2D vector2;
  vector2.X = vector.X + PosX + Size.X / 2.f;
  vector2.Y = -vector.Y + PosY + Size.Y / 2.f;
  bool flag2 = vector2.X > PosX + Size.X;
  if (flag2) {
    vector2.X = PosX + Size.X;
  } else {
    bool flag3 = vector2.X < PosX;
    if (flag3) {
      vector2.X = PosX;
    }
  }
  bool flag4 = vector2.Y > PosY + Size.Y;
  if (flag4) {
    vector2.Y = PosY + Size.Y;
  } else {
    bool flag5 = vector2.Y < PosY;
    if (flag5) {
      vector2.Y = PosY;
    }
  }
  bool flag6 = vector2.Y == PosY || vector2.X == PosX;
  if (flag6) {
    flag = true;
  }
  outbuff = flag;
  return vector2;
}
void VectorAnglesRadar(FVector &forward, FVector &angles) {
  if (forward.X == 0.f && forward.Y == 0.f) {
    angles.X = forward.Z > 0.f ? -90.f : 90.f;
    angles.Y = 0.f; // done
  } else {
    angles.X = RAD2DEG(atan2(-forward.Z, forward.Size()));
    angles.Y = RAD2DEG(atan2(forward.Y, forward.X));
  }
  angles.Z = 0.f;
}
void RotateTriangle(std::array<FVector2D, 39> &points, float rotation) {
  const auto points_center =
      (points.at(0) + points.at(1) + points.at(2) + points.at(3) +
       points.at(4) + points.at(5) + points.at(6) + points.at(7) +
       points.at(8) + points.at(9) + points.at(10) + points.at(11) +
       points.at(12) + points.at(13) + points.at(14) + points.at(15) +
       points.at(16) + points.at(17) + points.at(18) + points.at(19) +
       points.at(20) + points.at(21) + points.at(22) + points.at(23) +
       points.at(24) + points.at(25) + points.at(26) + points.at(27) +
       points.at(28) + points.at(29) + points.at(30) + points.at(31) +
       points.at(32) + points.at(33) + points.at(34) + points.at(35) +
       points.at(36) + points.at(37) + points.at(38)) /
      39;
  for (auto &point : points) {
    point = point - points_center;
    const auto temp_x = point.X;
    const auto temp_y = point.Y;
    const auto theta = DEG2RAD(rotation);
    const auto c = cosf(theta);
    const auto s = sinf(theta);
    point.X = temp_x * c - temp_y * s;
    point.Y = temp_x * s + temp_y * c;
    point = point + points_center;
  }
}
void DrawArrows(AHUD *hud, std::array<FVector2D, 39> Loc, float thickness,
                FLinearColor color) {

  DrawLine(hud, Loc.at(0), Loc.at(1), thickness * 1.f, color);
  DrawLine(hud, Loc.at(1), Loc.at(2), thickness * 1.f, color);
  DrawLine(hud, Loc.at(2), Loc.at(6), thickness * 1.f, color);
  DrawLine(hud, Loc.at(6), Loc.at(5), thickness * 1.f, color);
  DrawLine(hud, Loc.at(5), Loc.at(4), thickness * 1.f, color);
  DrawLine(hud, Loc.at(4), Loc.at(3), thickness * 1.f, color);
  DrawLine(hud, Loc.at(3), Loc.at(0), thickness * 1.f, color);
}
void FixTriangle(float &XPos, float &YPos, int screenDist) {
  //
  // âââââââââTriangle X Posâââââââââââââ
  if (XPos > (screenWidth - 16)) {
    XPos = screenWidth;
    XPos -= screenDist;
  }
  // ââââââââââââââââââââââ
  if (XPos < 16) {
    XPos = 16;
    XPos += screenDist;
  }
  // âââââââââ Triangle Y Pos âââââââââââââ
  if (YPos > (screenHeight - 16)) {
    YPos = screenHeight;
    YPos -= screenDist;
  }
  if (YPos < 16) {
    YPos = 16;
    YPos += screenDist;
  }
}
void DrawRectangle(AHUD *HUD, FVector2D Pos, float Width, float Height,
                   float Thickness, FLinearColor Color) {
  HUD->DrawLine(Pos.X, Pos.Y, Pos.X + Width, Pos.Y, Color, Thickness);
  HUD->DrawLine(Pos.X, Pos.Y, Pos.X, Pos.Y + Height, Color, Thickness);
  HUD->DrawLine(Pos.X + Width, Pos.Y, Pos.X + Width, Pos.Y + Height, Color,
                Thickness);
  HUD->DrawLine(Pos.X, Pos.Y + Height, Pos.X + Width, Pos.Y + Height, Color,
                Thickness);
}

void DrawText(AHUD *HUD, FString Text, FVector2D Pos, FLinearColor Color,
              bool isCenter = true) {
  UCanvas *DebugCanvas = HUD->DebugCanvas;
  DebugCanvas->K2_DrawText(tslFont, Text, Pos, Color, 1.f, {}, {}, isCenter,
                           isCenter, false, {});
}
void DrawLine(AHUD *HUD, FVector2D posFrom, FVector2D posTo, float Thickness,
              FLinearColor Color) {
  HUD->DrawLine(posFrom.X, posFrom.Y, posTo.X, posTo.Y, Color, Thickness);
}
void DrawFilledRectangle(AHUD *HUD, FVector2D Pos, float Width, float Height,
                         FLinearColor Color) {
  HUD->DrawRect(Color, Pos.X, Pos.Y, Width, Height);
}
void DrawCircle(AHUD *HUD, int x, int y, int radius, int numsides,
                FLinearColor OutlineColor) {
  float Step = M_PI * 2.0 / numsides;
  int Count = 0;
  FVector2D V[128];
  for (float a = 0; a < M_PI * 2.0; a += Step) {
    float X1 = radius * cos(a) + x;
    float Y1 = radius * sin(a) + y;
    float X2 = radius * cos(a + Step) + x;
    float Y2 = radius * sin(a + Step) + y;
    V[Count].X = X1;
    V[Count].Y = Y1;
    V[Count + 1].X = X2;
    V[Count + 1].Y = Y2;
    HUD->Canvas->K2_DrawLine(FVector2D({V[Count].X, V[Count].Y}),
                             FVector2D({X2, Y2}), 1.5f, OutlineColor);
  }
}

void Box4Line(AHUD *HUD, float thicc, int x, int y, int w, int h,
              FLinearColor color) {
  int iw = w / 4;
  int ih = h / 4;

  HUD->DrawLine(x, y, x + iw, y, color, thicc);
  HUD->DrawLine(x + w - iw, y, x + w, y, color, thicc);
  HUD->DrawLine(x, y, x, y + ih, color, thicc);
  HUD->DrawLine(x + w - 1, y, x + w - 1, y + ih, color, thicc);

  // bottom
  HUD->DrawLine(x, y + h, x + iw, y + h, color, thicc);
  HUD->DrawLine(x + w - iw, y + h, x + w, y + h, color, thicc);
  HUD->DrawLine(x, y + h - ih, x, y + h, color, thicc);
  HUD->DrawLine(x + w - 1, y + h - ih, x + w - 1, y + h, color, thicc);
}

#define W2S(w, s)                                                              \
  UGameplayStatics::ProjectWorldToScreen(g_PlayerController, w, false, s)

UGameplayStatics *iosde = (UGameplayStatics *)UGameplayStatics::StaticClass();

static std::unordered_set<uint32_t> AlreadyChangedSet;
static std::mutex AlreadyChangedSetMutex;

uintptr_t GetVirtualFunctionAddress(uintptr_t clazz, uintptr_t index) {
  if (!clazz) {
    return 0;
  }
  uintptr_t vtablePtr = *reinterpret_cast<uintptr_t *>(clazz);
  if (!vtablePtr) {
    return 0;
  }

  return *(reinterpret_cast<uintptr_t *>(vtablePtr) + index);
}
int glWidth, glHeight;

auto GetTargetForAimBotByFOV() {
  UGameplayStatics *GameplayStatics =
      (UGameplayStatics *)UGameplayStatics::StaticClass();
  ASTExtraPlayerCharacter *result = 0;
  ASTExtraPlayerCharacter *localPlayer = 0;
  ASTExtraPlayerController *localPlayerController = 0;

  auto GWorld = GetFullWorld();
  if (IsValidAddress((kaddr)GWorld)) {
    UNetDriver *NetDriver = GWorld->NetDriver;
    if (IsValidAddress((kaddr)NetDriver)) {
      UNetConnection *ServerConnection = NetDriver->ServerConnection;
      if (IsValidAddress((kaddr)ServerConnection)) {
        localPlayerController =
            (ASTExtraPlayerController *)ServerConnection->PlayerController;
      }
    }

    if (IsValidAddress((kaddr)localPlayerController)) {
      std::vector<ASTExtraPlayerCharacter *> PlayerCharacter;
      GetAllActors(PlayerCharacter);

      if (IsValidAddress((kaddr)localPlayerController->Pawn)) {
        localPlayer = (ASTExtraPlayerCharacter *)localPlayerController->Pawn;
      } else {
        for (auto actor : PlayerCharacter) {
          if (actor->PlayerKey ==
              ((ASTExtraPlayerController *)localPlayerController)->PlayerKey) {
            localPlayer = actor;
            break;
          }
        }
      }

      if (localPlayer) {
        float max = std::numeric_limits<float>::infinity();

        for (auto Player : PlayerCharacter) {
          if (!IsValidAddress((kaddr)Player))
            continue;

          float Distance = Player->GetDistanceTo(localPlayer) / 100.f;
          if (AimBotDistance < Distance)
            continue;
          if (Player->PlayerKey == localPlayer->PlayerKey)
            continue;
          if (Player->TeamID == localPlayer->TeamID)
            continue;
          if (Player->bDead)
            continue;
          if (Player->bHidden)
            continue;
          if (!IsValidAddress((kaddr)Player->Mesh))
            continue;
          if (!IsValidAddress((kaddr)Player->RootComponent))
            continue;

          if (preferences.Config.SilentAim.IgnoreKnocked) {
            if (Player->Health == 0.0f)
              continue;
          }
          if (isAimvisual) {
            if (!localPlayerController->LineOfSightTo(Player, {0, 0, 0}, true))
              continue;
          }
          if (preferences.Config.SilentAim.IgnoreBot) {
            if (Player->bEnsure)
              continue;
          }
          auto Root = Player->RootComponent->K2_GetComponentLocation();
          auto Head = Player->GetBonePos(("Head"), FVector());
          FVector2D RootSc, HeadSc;
          if (GameplayStatics->ProjectWorldToScreen(g_PlayerController, Root,
                                                    false, &RootSc) &&
              GameplayStatics->ProjectWorldToScreen(g_PlayerController, Head,
                                                    false, &HeadSc)) {
            float height = abs(HeadSc.Y - RootSc.Y);
            float width = height * 0.65f;
            FVector middlePoint = {HeadSc.X + (width / 2),
                                   HeadSc.Y + (height / 2), 0};
            if ((middlePoint.X >= 0 && middlePoint.X <= screenWidth) &&
                (middlePoint.Y >= 0 && middlePoint.Y <= screenHeight)) {
              FVector2D v2Middle = FVector2D((float)(screenWidth / 2),
                                             (float)(screenHeight / 2));
              FVector2D v2Loc = FVector2D(middlePoint.X, middlePoint.Y);
              if (isInsideFOV((int)middlePoint.X, (int)middlePoint.Y)) {
                float dist = FVector2D::Distance(v2Middle, v2Loc);
                if (dist < max) {
                  max = dist;
                  result = Player;
                }
              }
            }
          }
        }
      }
    }
  }
  return result;
}

bool isInsideFOV(int x, int y) {
  if (!preferences.Config.SilentAim.Fov)
    return true;
  int circle_x = screenWidth / 2;
  int circle_y = screenHeight / 2;
  int rad = (int)preferences.Config.SilentAim.Fov * 2.0f;
  return (x - circle_x) * (x - circle_x) + (y - circle_y) * (y - circle_y) <=
         rad * rad;
}

void IMGUI_GOD(FRotator &angles) {
  if (angles.Pitch > 180)
    angles.Pitch -= 360;
  if (angles.Pitch < -180)
    angles.Pitch += 360;

  if (angles.Pitch < -75.f)
    angles.Pitch = -75.f;
  else if (angles.Pitch > 75.f)
    angles.Pitch = 75.f;

  while (angles.Yaw < -180.0f)
    angles.Yaw += 360.0f;
  while (angles.Yaw > 180.0f)
    angles.Yaw -= 360.0f;
}

void IMGUI_GOD(float *angles) {
  if (angles[0] > 180)
    angles[0] -= 360;
  if (angles[0] < -180)
    angles[0] += 360;

  if (angles[0] < -75.f)
    angles[0] = -75.f;
  else if (angles[0] > 75.f)
    angles[0] = 75.f;

  while (angles[1] < -180.0f)
    angles[1] += 360.0f;
  while (angles[1] > 180.0f)
    angles[1] -= 360.0f;
}

void IMGUI_GOD(FVector2D angles) {
  if (angles.X > 180)
    angles.X -= 360;
  if (angles.X < -180)
    angles.X += 360;

  if (angles.X < -75.f)
    angles.X = -75.f;
  else if (angles.X > 75.f)
    angles.X = 75.f;

  while (angles.Y < -180.0f)
    angles.Y += 360.0f;
  while (angles.Y > 180.0f)
    angles.Y -= 360.0f;
}

void RenderESP(AHUD *HUD, int ScreenWidth, int ScreenHeight) {
  updateSkin();
  ASTExtraPlayerCharacter *localPlayer = 0;
  ASTExtraPlayerController *localPlayerController = 0;
  glWidth = ScreenWidth;
  glHeight = ScreenHeight;
  UCanvas *Canvas = HUD->Canvas;
  if (Canvas) {
    static bool loadFont = false;
    if (!loadFont) {
      LoadFont();
      loadFont = true;
    }

    if (!robotoFont || !tslFont || !robotoTinyFont)
      return;
    UGameplayStatics *gGameplayStatics =
        (UGameplayStatics *)UGameplayStatics::StaticClass();
    UKismetMathLibrary *UMC =
        (UKismetMathLibrary *)UKismetMathLibrary::StaticClass();
    auto Actors = getActors();
    auto GWorld = GetFullWorld();
    if (GWorld) {
      UNetDriver *NetDriver = GWorld->NetDriver;
      if (NetDriver) {
        UNetConnection *ServerConnection = NetDriver->ServerConnection;
        if (ServerConnection) {
          localPlayerController =
              (ASTExtraPlayerController *)ServerConnection->PlayerController;
        }
      }

      if (localPlayerController) {
        std::vector<ASTExtraPlayerCharacter *> PlayerCharacter;
        GetAllActors(PlayerCharacter);
        for (auto actor = PlayerCharacter.begin();
             actor != PlayerCharacter.end(); actor++) {
          auto Actor = *actor;

          if (Actor->PlayerKey ==
              ((ASTExtraPlayerController *)localPlayerController)->PlayerKey) {
            localPlayer = Actor;
            break;
          }
        }

        {
          if (localPlayer) {
            if (WideView) {
              auto ThirdPersonCameraComponent =
                  localPlayer->ThirdPersonCameraComponent;
              if (ThirdPersonCameraComponent) {
                *(float *)((uintptr_t)&ThirdPersonCameraComponent->OrthoWidth -
                           sizeof(float)) = WideValue;
              }
            }
            if (!localPlayer->IsUsingGrenade()) {
              auto WeaponManagerComponent = localPlayer->WeaponManagerComponent;
              if (WeaponManagerComponent) {
                auto propSlot =
                    WeaponManagerComponent->GetCurrentUsingPropSlot();
                if ((int)propSlot.GetValue() >= 1 &&
                    (int)propSlot.GetValue() <= 3) {
                  auto CurrentWeaponReplicated =
                      (ASTExtraShootWeapon *)
                          WeaponManagerComponent->CurrentWeaponReplicated;
                  if (CurrentWeaponReplicated) {
                    auto ShootWeaponEntityComp =
                        CurrentWeaponReplicated->ShootWeaponEntityComp;
                    auto ShootWeaponEffectComp =
                        CurrentWeaponReplicated->ShootWeaponEffectComp;

                    auto ID = CurrentWeaponReplicated->GetWeaponID();
                    if (ID != 108004 && ID != 108003 && ID != 108002 &&
                        ID != 108001 && ID != 108000 && ID != 108005 &&
                        ID != 108006 && ID != 108007)
                      if (ShootWeaponEntityComp && ShootWeaponEffectComp) {
                        if (Crosshair) {
                          static float cnt = 0.0f;
                          float r = cos(cnt) * .5f + .5f;
                          float g = cos(cnt - 2.f * 3.14 / 3.f) * .5f + .5f;
                          float b = cos(cnt - 4.f * 3.14 / 3.f) * .5f + .5f;
                          if (cnt >= FLT_MAX) {
                            cnt = 0.0f;
                          } else {
                            cnt += 0.01f;
                          }

                          memset(&ShootWeaponEntityComp->DeviationInfo, 0,
                                 sizeof(FSDeviation));
                          memset(&ShootWeaponEntityComp->RecoilInfo, 0,
                                 sizeof(FSRecoilInfo));

                          ShootWeaponEntityComp->ShotGunCenterPerc = 0.0f;
                          ShootWeaponEntityComp->ShotGunVerticalSpread = 0.0f;
                          ShootWeaponEntityComp->ShotGunHorizontalSpread = 0.0f;
                          ShootWeaponEntityComp->GameDeviationFactor = 0.0f;
                          ShootWeaponEntityComp->GameDeviationAccuracy = 0.0f;
                          ShootWeaponEntityComp->CrossHairInitialSize = 0.0f;
                          ShootWeaponEntityComp->CrossHairBurstSpeed = 0.0f;
                          ShootWeaponEntityComp->CrossHairBurstIncreaseSpeed =
                              0.0f;
                          ShootWeaponEntityComp->VehicleWeaponDeviationAngle =
                              0.0f;
                        }
                      }
                  }
                }
              }
            }

            auto WeaponManagerComponent = localPlayer->WeaponManagerComponent;

            if (ESPPlayer) {
              int totalEnemies = 0, totalBots = 0;
              std::vector<ASTExtraPlayerCharacter *> PlayerCharacter;
              GetAllActors(PlayerCharacter);
              for (auto actor = PlayerCharacter.begin();
                   actor != PlayerCharacter.end(); actor++) {
                auto Player = *actor;

                float Distance = Player->GetDistanceTo(localPlayer) / 100.f;
                if (Distance > EspDistance)
                  continue;

                if (Player->PlayerKey == localPlayer->PlayerKey)
                  continue;

                if (Player->TeamID == localPlayer->TeamID)
                  continue;

                if (Player->bDead)
                  continue;

                if (Player->bHidden)
                  continue;

                if (!Player->RootComponent)
                  continue;

                if (Config.ESPMenu.HideBot) {
                  if (Player->bEnsure)
                    continue;
                }

                if (Player->bEnsure)
                  totalBots++;
                else
                  totalEnemies++;

                bool IsVisible = localPlayerController->LineOfSightTo(
                    Player, {0, 0, 0}, true);

                FLinearColor ColorVisible;
                FLinearColor ColorVisibles;

                if (Player->bEnsure) {
                  ColorVisible = COLOR_WHITE;
                  ColorVisibles = COLOR_WHITE;
                }

                if (!localPlayerController->LineOfSightTo(Player, {0, 0, 0},
                                                          true)) {
                  ColorVisible = {1.f, 1.f, 1.f, 1.f};
                } else {
                  ColorVisible = {0.f, 1.f, 0.f, 1.f};
                }
                if (!localPlayerController->LineOfSightTo(Player, {0, 0, 0},
                                                          true)) {
                  ColorVisibles = {1.f, 0.f, 0.f, 1.f};
                } else {
                  ColorVisibles = {0.f, 1.f, 0.f, 1.f};
                }
                if (Player->Health <= 0) {
                  ColorVisibles = {0.f, 0.f, 0.f, 1.f};
                  ColorVisible = {0.f, 0.f, 0.f, 1.f};
                }

                if (IsVisible) {
                  if (Player->bEnsure) {
                    // white color
                    visCol.R = 0.f;
                    visCol.G = 0.5f;
                    visCol.B = 0.f;
                    visCol.A = 1.f;
                  } else if (Player->Health == 0.0f) {
                    // drak green if knock down and visible
                    visCol.R = 0.0f;
                    visCol.G = 0.3f;
                    visCol.B = 0.0f;
                    visCol.A = 1.0f;
                  } else {
                    // green
                    visCol.R = 0.f;
                    visCol.G = 0.5f;
                    visCol.B = 0.f;
                    visCol.A = 1.f;
                  }
                } else if (Player->bEnsure) {
                  // gray R G B A
                  //     FLinearColor Gray = { 0.501960814f, 0.501960814f,
                  //     0.501960814f, 1.000000000f };
                  visCol.R = 0.435294117f;
                  visCol.G = 0.501960814f;
                  visCol.B = 0.501960814f;
                  visCol.A = 1.000000000f;
                  // if knocked down player color
                } else if (Player->Health == 0.0f) {
                  // drak++ red if knocked down and not visible
                  visCol.R = 0.549019607f;
                  visCol.G = 0.039215686f;
                  visCol.B = 0.050980392f;
                  visCol.A = 1.0f;
                } else {
                  // red
                  visCol.R = 1.f;
                  visCol.G = 0.f;
                  visCol.B = 0.f;
                  visCol.A = 1.f;
                }
                if (Player->IsInvincible) {
                  // yallow
                  visCol.R = 1.f;
                  visCol.G = 1.f;
                  visCol.B = 0.f;
                  visCol.A = 1.f;
                }
                // =======================================================
                // Sá»¬A Lá»I Cáº¢NH BÃO 360 (ALERT ARROWS)
                // =======================================================

                // =======================================================
                FVector Head = GetBoneLocationByName(Player, "Head");
                Head.Z += 12.5f;
                FVector Root = GetBoneLocationByName(Player, "Root");
                FVector upper_r = GetBoneLocationByName(Player, "upperarm_r");
                FVector lowerarm_r =
                    GetBoneLocationByName(Player, "lowerarm_r");
                FVector hand_r = GetBoneLocationByName(Player, "hand_r");
                FVector upper_l = GetBoneLocationByName(Player, "upperarm_l");
                FVector lowerarm_l =
                    GetBoneLocationByName(Player, "lowerarm_l");
                FVector hand_l = GetBoneLocationByName(Player, "hand_l");
                FVector thigh_l = GetBoneLocationByName(Player, "thigh_l");
                FVector calf_l = GetBoneLocationByName(Player, "calf_l");
                FVector foot_l = GetBoneLocationByName(Player, "foot_l");
                FVector thigh_r = GetBoneLocationByName(Player, "thigh_r");
                FVector calf_r = GetBoneLocationByName(Player, "calf_r");
                FVector foot_r = GetBoneLocationByName(Player, "foot_r");
                FVector neck_01 = GetBoneLocationByName(Player, "neck_01");
                FVector pelvis = GetBoneLocationByName(Player, "pelvis");
                if (Config.ESPMenu.Alert) {
                  FVector2D ScreenPos;
                  // 1. Kiá»m tra xem tá»a Äá» Root cá»§a Äá»ch cÃ³ trÃªn mÃ n hÃ¬nh khÃ´ng
                  bool bIsOnScreen = gGameplayStatics->ProjectWorldToScreen(
                      localPlayerController, Root, false, &ScreenPos);

                  // 2. Kiá»m tra xem tá»a Äá» cÃ³ bá» trÃ n ra ngoÃ i viá»n mÃ n hÃ¬nh
                  // khÃ´ng
                  bool bIsOutsideBounds =
                      (ScreenPos.X < 0 || ScreenPos.X > ScreenWidth ||
                       ScreenPos.Y < 0 || ScreenPos.Y > ScreenHeight);

                  // 3. CHá» Váº¼ KHI KHÃNG á» TRONG MÃN HÃNH HOáº¶C ÄÃ Bá» KHUáº¤T VIá»N
                  if (!bIsOnScreen || bIsOutsideBounds) {
                    FVector CamLoc = localPlayerController->PlayerCameraManager
                                         ->CameraCache.POV.Location;
                    FRotator CamRot = localPlayerController->PlayerCameraManager
                                          ->CameraCache.POV.Rotation;
                    FVector EnemyLoc = Player->K2_GetActorLocation();

                    // TÃ­nh gÃ³c tá»« Camera chÄ©a vá» phÃ­a Äá»ch
                    FVector Direction =
                        UMC->Subtract_VectorVector(EnemyLoc, CamLoc);
                    FRotator EnemyRot = UMC->Conv_VectorToRotator(Direction);

                    // Láº¥y Äá» lá»ch gÃ³c (Yaw)
                    float YawDiff = EnemyRot.Yaw - CamRot.Yaw;

                    // Chuyá»n Äá»i sang Radian (Trá»« 90 Äá» Äá» Äiá»m 0 náº±m á» chÃ­nh
                    // giá»¯a phÃ­a trÃªn mÃ n hÃ¬nh)
                    float AngleRadian = DEG2RAD(YawDiff - 90.0f);

                    // BÃ¡n kÃ­nh hÃ¬nh trÃ²n (Khoáº£ng cÃ¡ch tá»« tÃ¢m mÃ n hÃ¬nh Äáº¿n mÅ©i
                    // tÃªn)
                    float Radius = ScreenHeight * 0.40f;
                    float CenterX = ScreenWidth / 2.0f;
                    float CenterY = ScreenHeight / 2.0f;

                    // Tá»a Äá» váº½ mÅ©i tÃªn
                    float Point_X = CenterX + (Radius * cosf(AngleRadian));
                    float Point_Y = CenterY + (Radius * sinf(AngleRadian));

                    // Copy nguyÃªn máº£ng 39 Äiá»m tá»a Äá» cÅ© cá»§a báº¡n vÃ o ÄÃ¢y
                    std::array<FVector2D, 39> points{
                        FVector2D((float)Point_X - (5.6f * 3.f),
                                  Point_Y - (7.3f * 2.f)),
                        FVector2D((float)Point_X + (11.6f * 2.f), Point_Y),
                        FVector2D((float)Point_X - (5.6f * 2.f),
                                  Point_Y + (7.3f * 2.f)),
                        FVector2D((float)Point_X - (5.6f * 2.f),
                                  Point_Y - (4.3f * 2.f)),
                        FVector2D((float)Point_X - (19.5f * 2.f),
                                  Point_Y - (4.3f * 2.f)),
                        FVector2D((float)Point_X - (19.5f * 2.f),
                                  Point_Y + (4.3f * 2.f)),
                        FVector2D((float)Point_X - (5.6f * 2.f),
                                  Point_Y + (4.3f * 2.f)),
                        FVector2D((float)Point_X + (10.3f * 2.f), Point_Y),
                        FVector2D((float)Point_X - (5.f * 2.f),
                                  Point_Y - (3.f * 2.f)),
                        FVector2D((float)Point_X - (5.f * 2.f),
                                  Point_Y + (3.f * 2.f)),
                        FVector2D((float)Point_X - (5.f * 2.f),
                                  Point_Y - (6.5f * 2.f)),
                        FVector2D((float)Point_X - (5.f * 2.f),
                                  Point_Y - (5.5f * 2.f)),
                        FVector2D((float)Point_X - (5.f * 2.f),
                                  Point_Y - (3.f * 2.f)),
                        FVector2D((float)Point_X - (5.f * 2.f),
                                  Point_Y - (3.f * 2.f)),
                        FVector2D((float)Point_X - (5.f * 2.f),
                                  Point_Y - (2.5f * 2.f)),
                        FVector2D((float)Point_X - (5.f * 2.f),
                                  Point_Y - (1.5f * 2.f)),
                        FVector2D((float)Point_X - (5.f * 2.f),
                                  Point_Y - (0.5f * 2.f)),
                        FVector2D((float)Point_X - (5.f * 2.f),
                                  Point_Y + (6.5f * 2.f)),
                        FVector2D((float)Point_X - (5.f * 2.f),
                                  Point_Y + (5.5f * 2.f)),
                        FVector2D((float)Point_X - (5.f * 2.f),
                                  Point_Y + (3.f * 2.f)),
                        FVector2D((float)Point_X - (5.f * 2.f),
                                  Point_Y + (3.f * 2.f)),
                        FVector2D((float)Point_X - (5.f * 2.f),
                                  Point_Y + (2.5f * 2.f)),
                        FVector2D((float)Point_X - (5.f * 2.f),
                                  Point_Y + (1.5f * 2.f)),
                        FVector2D((float)Point_X - (5.f * 2.f), Point_Y),
                        FVector2D((float)Point_X - (5.f * 2.f),
                                  Point_Y + (0.2f * 2.f)),
                        FVector2D((float)Point_X - (5.f * 2.f),
                                  Point_Y - (0.2f * 2.f)),
                        FVector2D((float)Point_X - (18.5f * 2.f),
                                  Point_Y - (3.75f * 2.f)),
                        FVector2D((float)Point_X - (18.5f * 3.f),
                                  Point_Y - (3.f * 2.f)),
                        FVector2D((float)Point_X - (18.5f * 2.f),
                                  Point_Y - (2.f * 2.f)),
                        FVector2D((float)Point_X - (18.5f * 2.f),
                                  Point_Y - (1.f * 2.f)),
                        FVector2D((float)Point_X - (18.5f * 2.f),
                                  Point_Y - (0.5f * 2.f)),
                        FVector2D((float)Point_X - (18.5f * 2.f),
                                  Point_Y - (0.2f * 2.f)),
                        FVector2D((float)Point_X - (18.5f * 2.f), Point_Y),
                        FVector2D((float)Point_X - (18.5f * 2.f),
                                  Point_Y + (3.75f * 2.f)),
                        FVector2D((float)Point_X - (18.5f * 2.f),
                                  Point_Y + (3.f * 2.f)),
                        FVector2D((float)Point_X - (18.5f * 2.f),
                                  Point_Y + (2.f * 2.f)),
                        FVector2D((float)Point_X - (18.5f * 2.f),
                                  Point_Y + (1.f * 2.f)),
                        FVector2D((float)Point_X - (18.5f * 2.f),
                                  Point_Y + (0.5f * 2.f)),
                        FVector2D((float)Point_X - (18.5f * 2.f),
                                  Point_Y + (0.2f * 2.f)),
                    };

                    // 4. Xoay gÃ³c (DÃ¹ng YawDiff Äá» xoay cho mÅ©i tÃªn hÆ°á»ng ra
                    // mÃ©p viá»n, +90 Äá» bÃ¹ gÃ³c nhá»n)
                    RotateTriangle(points, YawDiff - 90.0f);

                    float Thickness = 3.f;
                    if (Player->bEnsure) {
                      DrawArrows(HUD, points, Thickness, COLOR_WHITE);
                    } else {
                      DrawArrows(HUD, points, Thickness, visCol);
                    }
                  }
                }
                FVector2D HeadSc, RootSc, upper_rPoSC, lowerarm_rPoSC,
                    hand_rPoSC, upper_lPoSC, hand_lPoSC, thigh_lPoSC,
                    calf_lPoSC, foot_lPoSC, thigh_rPoSC, calf_rPoSC, foot_rPoSC,
                    neck_01PoSC, pelvisPoSC, lowerarm_lSC;
                if (gGameplayStatics->ProjectWorldToScreen(
                        localPlayerController, Head, false, &HeadSc) &&
                    gGameplayStatics->ProjectWorldToScreen(
                        localPlayerController, upper_r, false, &upper_rPoSC) &&
                    gGameplayStatics->ProjectWorldToScreen(
                        localPlayerController, upper_l, false, &upper_lPoSC) &&
                    gGameplayStatics->ProjectWorldToScreen(
                        localPlayerController, lowerarm_r, false,
                        &lowerarm_rPoSC) &&
                    gGameplayStatics->ProjectWorldToScreen(
                        localPlayerController, hand_r, false, &hand_rPoSC) &&
                    gGameplayStatics->ProjectWorldToScreen(
                        localPlayerController, lowerarm_l, false,
                        &lowerarm_lSC) &&
                    gGameplayStatics->ProjectWorldToScreen(
                        localPlayerController, hand_l, false, &hand_lPoSC) &&
                    gGameplayStatics->ProjectWorldToScreen(
                        localPlayerController, thigh_l, false, &thigh_lPoSC) &&
                    gGameplayStatics->ProjectWorldToScreen(
                        localPlayerController, calf_l, false, &calf_lPoSC) &&
                    gGameplayStatics->ProjectWorldToScreen(
                        localPlayerController, foot_l, false, &foot_lPoSC) &&
                    gGameplayStatics->ProjectWorldToScreen(
                        localPlayerController, thigh_r, false, &thigh_rPoSC) &&
                    gGameplayStatics->ProjectWorldToScreen(
                        localPlayerController, calf_r, false, &calf_rPoSC) &&
                    gGameplayStatics->ProjectWorldToScreen(
                        localPlayerController, foot_r, false, &foot_rPoSC) &&
                    gGameplayStatics->ProjectWorldToScreen(
                        localPlayerController, neck_01, false, &neck_01PoSC) &&
                    gGameplayStatics->ProjectWorldToScreen(
                        localPlayerController, pelvis, false, &pelvisPoSC) &&
                    gGameplayStatics->ProjectWorldToScreen(
                        localPlayerController, Root, false, &RootSc)) {

                  bool IsVisible = localPlayerController->LineOfSightTo(
                      Player, {0, 0, 0}, true);
                  FLinearColor Color = {1.0f, 0, 0, 1.0f};
                  if (IsVisible)
                    Color = {0, 1.0f, 0, 1.0f};

                  if (Config.ESPMenu.Line) {
                    auto AboveHead = Player->GetHeadLocation(true);
                    AboveHead.Z += 35.f;
                    FVector2D AboveHeadSc;
                    if (gGameplayStatics->ProjectWorldToScreen(
                            localPlayerController, AboveHead, false,
                            &AboveHeadSc)) {
                      DrawLine(
                          HUD,
                          FVector2D(static_cast<float>(screenWidth / 2), 0),
                          FVector2D(AboveHeadSc.X, AboveHeadSc.Y - 40), 1.5f,
                          ColorVisible);
                    }
                  }
                  if (Config.ESPMenu.Skeleton) {
                    FName BoneID[18] = {"Head",       "neck_01",    "spine_03",
                                        "spine_02",   "spine_01",   "pelvis",
                                        "upperarm_r", "lowerarm_r", "hand_r",
                                        "upperarm_l", "lowerarm_l", "hand_l",
                                        "thigh_r",    "calf_r",     "foot_r",
                                        "thigh_l",    "calf_l",     "foot_l"};
                    FVector2D Bones[18];
                    bool IsVisBone[18];
                    for (int i = 0; i < 18; i++) {
                      FVector BoneID_0 =
                          GetBoneLocationByName(Player, BoneID[i]);
                      gGameplayStatics->ProjectWorldToScreen(
                          localPlayerController, BoneID_0, false, &Bones[i]);
                      IsVisBone[i] = localPlayerController->LineOfSightTo(
                          localPlayerController->PlayerCameraManager, BoneID_0,
                          false);
                    }
                    if (Player->bEnsure) {
                      DrawCircle(HUD, Bones[0].X, Bones[0].Y, 3, 12,
                                 IsVisBone[0]
                                     ? FLinearColor(0.f, 1.f, 1.f, 1.f)
                                     : FLinearColor(1.f, 1.f, 1.f, 1.f));
                      DrawLine(HUD, Bones[0], Bones[1], EspSktonThik,
                               IsVisBone[0] ? FLinearColor(0.f, 1.f, 1.f, 1.f)
                                            : FLinearColor(1.f, 1.f, 1.f, 1.f));
                      DrawLine(HUD, Bones[1], Bones[2], EspSktonThik,
                               IsVisBone[1] ? FLinearColor(0.f, 1.f, 1.f, 1.f)
                                            : FLinearColor(1.f, 1.f, 1.f, 1.f));
                      DrawLine(HUD, Bones[2], Bones[3], EspSktonThik,
                               IsVisBone[2] ? FLinearColor(0.f, 1.f, 1.f, 1.f)
                                            : FLinearColor(1.f, 1.f, 1.f, 1.f));
                      DrawLine(HUD, Bones[3], Bones[4], EspSktonThik,
                               IsVisBone[3] ? FLinearColor(0.f, 1.f, 1.f, 1.f)
                                            : FLinearColor(1.f, 1.f, 1.f, 1.f));
                      DrawLine(HUD, Bones[4], Bones[5], EspSktonThik,
                               IsVisBone[4] ? FLinearColor(0.f, 1.f, 1.f, 1.f)
                                            : FLinearColor(1.f, 1.f, 1.f, 1.f));
                      DrawLine(HUD, Bones[1], Bones[6], EspSktonThik,
                               IsVisBone[1] ? FLinearColor(0.f, 1.f, 1.f, 1.f)
                                            : FLinearColor(1.f, 1.f, 1.f, 1.f));
                      DrawLine(HUD, Bones[6], Bones[7], EspSktonThik,
                               IsVisBone[6] ? FLinearColor(0.f, 1.f, 1.f, 1.f)
                                            : FLinearColor(1.f, 1.f, 1.f, 1.f));
                      DrawLine(HUD, Bones[7], Bones[8], EspSktonThik,
                               IsVisBone[7] ? FLinearColor(0.f, 1.f, 1.f, 1.f)
                                            : FLinearColor(1.f, 1.f, 1.f, 1.f));
                      DrawLine(HUD, Bones[1], Bones[9], EspSktonThik,
                               IsVisBone[1] ? FLinearColor(0.f, 1.f, 1.f, 1.f)
                                            : FLinearColor(1.f, 1.f, 1.f, 1.f));
                      DrawLine(HUD, Bones[9], Bones[10], EspSktonThik,
                               IsVisBone[9] ? FLinearColor(0.f, 1.f, 1.f, 1.f)
                                            : FLinearColor(1.f, 1.f, 1.f, 1.f));
                      DrawLine(HUD, Bones[10], Bones[11], EspSktonThik,
                               IsVisBone[10]
                                   ? FLinearColor(0.f, 1.f, 1.f, 1.f)
                                   : FLinearColor(1.f, 1.f, 1.f, 1.f));
                      DrawLine(HUD, Bones[5], Bones[12], EspSktonThik,
                               IsVisBone[5] ? FLinearColor(0.f, 1.f, 1.f, 1.f)
                                            : FLinearColor(1.f, 1.f, 1.f, 1.f));
                      DrawLine(HUD, Bones[12], Bones[13], EspSktonThik,
                               IsVisBone[12]
                                   ? FLinearColor(0.f, 1.f, 1.f, 1.f)
                                   : FLinearColor(1.f, 1.f, 1.f, 1.f));
                      DrawLine(HUD, Bones[13], Bones[14], EspSktonThik,
                               IsVisBone[13]
                                   ? FLinearColor(0.f, 1.f, 1.f, 1.f)
                                   : FLinearColor(1.f, 1.f, 1.f, 1.f));
                      DrawLine(HUD, Bones[5], Bones[15], EspSktonThik,
                               IsVisBone[5] ? FLinearColor(0.f, 1.f, 1.f, 1.f)
                                            : FLinearColor(1.f, 1.f, 1.f, 1.f));
                      DrawLine(HUD, Bones[15], Bones[16], EspSktonThik,
                               IsVisBone[15]
                                   ? FLinearColor(0.f, 1.f, 1.f, 1.f)
                                   : FLinearColor(1.f, 1.f, 1.f, 1.f));
                      DrawLine(HUD, Bones[16], Bones[17], EspSktonThik,
                               IsVisBone[16]
                                   ? FLinearColor(0.f, 1.f, 1.f, 1.f)
                                   : FLinearColor(1.f, 1.f, 1.f, 1.f));
                    } else {
                      DrawCircle(HUD, Bones[0].X, Bones[0].Y, 3, 12,
                                 IsVisBone[0]
                                     ? FLinearColor(0.f, 1.f, 0.f, 1.f)
                                     : FLinearColor(1.f, 0.f, 0.f, 1.f));
                      DrawLine(HUD, Bones[0], Bones[1], EspSktonThik,
                               IsVisBone[0] ? FLinearColor(0.f, 1.f, 0.f, 1.f)
                                            : FLinearColor(1.f, 0.f, 0.f, 1.f));
                      DrawLine(HUD, Bones[1], Bones[2], EspSktonThik,
                               IsVisBone[1] ? FLinearColor(0.f, 1.f, 0.f, 1.f)
                                            : FLinearColor(1.f, 0.f, 0.f, 1.f));
                      DrawLine(HUD, Bones[2], Bones[3], EspSktonThik,
                               IsVisBone[2] ? FLinearColor(0.f, 1.f, 0.f, 1.f)
                                            : FLinearColor(1.f, 0.f, 0.f, 1.f));
                      DrawLine(HUD, Bones[3], Bones[4], EspSktonThik,
                               IsVisBone[3] ? FLinearColor(0.f, 1.f, 0.f, 1.f)
                                            : FLinearColor(1.f, 0.f, 0.f, 1.f));
                      DrawLine(HUD, Bones[4], Bones[5], EspSktonThik,
                               IsVisBone[4] ? FLinearColor(0.f, 1.f, 0.f, 1.f)
                                            : FLinearColor(1.f, 0.f, 0.f, 1.f));
                      DrawLine(HUD, Bones[1], Bones[6], EspSktonThik,
                               IsVisBone[1] ? FLinearColor(0.f, 1.f, 0.f, 1.f)
                                            : FLinearColor(1.f, 0.f, 0.f, 1.f));
                      DrawLine(HUD, Bones[6], Bones[7], EspSktonThik,
                               IsVisBone[6] ? FLinearColor(0.f, 1.f, 0.f, 1.f)
                                            : FLinearColor(1.f, 0.f, 0.f, 1.f));
                      DrawLine(HUD, Bones[7], Bones[8], EspSktonThik,
                               IsVisBone[7] ? FLinearColor(0.f, 1.f, 0.f, 1.f)
                                            : FLinearColor(1.f, 0.f, 0.f, 1.f));
                      DrawLine(HUD, Bones[1], Bones[9], EspSktonThik,
                               IsVisBone[1] ? FLinearColor(0.f, 1.f, 0.f, 1.f)
                                            : FLinearColor(1.f, 0.f, 0.f, 1.f));
                      DrawLine(HUD, Bones[9], Bones[10], EspSktonThik,
                               IsVisBone[9] ? FLinearColor(0.f, 1.f, 0.f, 1.f)
                                            : FLinearColor(1.f, 0.f, 0.f, 1.f));
                      DrawLine(HUD, Bones[10], Bones[11], EspSktonThik,
                               IsVisBone[10]
                                   ? FLinearColor(0.f, 1.f, 0.f, 1.f)
                                   : FLinearColor(1.f, 0.f, 0.f, 1.f));
                      DrawLine(HUD, Bones[5], Bones[12], EspSktonThik,
                               IsVisBone[5] ? FLinearColor(0.f, 1.f, 0.f, 1.f)
                                            : FLinearColor(1.f, 0.f, 0.f, 1.f));
                      DrawLine(HUD, Bones[12], Bones[13], EspSktonThik,
                               IsVisBone[12]
                                   ? FLinearColor(0.f, 1.f, 0.f, 1.f)
                                   : FLinearColor(1.f, 0.f, 0.f, 1.f));
                      DrawLine(HUD, Bones[13], Bones[14], EspSktonThik,
                               IsVisBone[13]
                                   ? FLinearColor(0.f, 1.f, 0.f, 1.f)
                                   : FLinearColor(1.f, 0.f, 0.f, 1.f));
                      DrawLine(HUD, Bones[5], Bones[15], EspSktonThik,
                               IsVisBone[5] ? FLinearColor(0.f, 1.f, 0.f, 1.f)
                                            : FLinearColor(1.f, 0.f, 0.f, 1.f));
                      DrawLine(HUD, Bones[15], Bones[16], EspSktonThik,
                               IsVisBone[15]
                                   ? FLinearColor(0.f, 1.f, 0.f, 1.f)
                                   : FLinearColor(1.f, 0.f, 0.f, 1.f));
                      DrawLine(HUD, Bones[16], Bones[17], EspSktonThik,
                               IsVisBone[16]
                                   ? FLinearColor(0.f, 1.f, 0.f, 1.f)
                                   : FLinearColor(1.f, 0.f, 0.f, 1.f));
                    }
                  }

                  if (Config.ESPMenu.Box) {
                    float boxHeight = abs(HeadSc.Y - RootSc.Y);
                    float boxWidth = boxHeight * 0.65f;
                    FVector2D vBox =
                        FVector2D(HeadSc.X - (boxWidth / 2), HeadSc.Y);
                    Box4Line(HUD, 1.5f, vBox.X, vBox.Y, boxWidth, boxHeight,
                             ColorVisibles);
                  }
                  // =======================================================
                  // Há» THá»NG Váº¼ THÃNG TIN TRÃN Äáº¦U (TÃN -> MÃU -> KHOáº¢NG CÃCH)
                  // =======================================================

                  float mWidthScale = std::min(0.1f * Distance, 35.f);
                  float mWidth = 160.f - mWidthScale;
                  float BoxX = HeadSc.X - (mWidth / 2.0f);

                  // BaseY lÃ  tá»a Äá» Y khá»i Äiá»m (SÃ¡t Äá»nh Äáº§u nhÃ¢n váº­t nháº¥t)
                  float BaseY = HeadSc.Y - 15.0f;

                  // 1. Váº¼ TÃN VÃ KHUNG ÄEN (Váº½ Äáº§u tiÃªn -> Náº±m dÆ°á»i cÃ¹ng)
                  if (Config.ESPMenu.Name) {
                    std::wstring wsName;
                    if (Player->bEnsure) {
                      wsName = L"BOT";
                    } else if (Player->PlayerName.IsValid()) {
                      wsName = Player->PlayerName.ToWString();
                    }

                    tslFont->LegacyFontSize =
                        max(10, 13 - (int)(Distance / 90));
                    float txtWidth, txtHeight;
                    HUD->GetTextSize(Player->PlayerName, tslFont, 1.f,
                                     &txtWidth, &txtHeight);

                    // Chiá»u cao khung Äen
                    float nameBoxHeight = txtHeight + 6.0f;
                    BaseY -= nameBoxHeight; // Äáº©y tá»a Äá» Y cao lÃªn Äá» váº½

                    // Váº½ Khung Äen
                    DrawFilledRectangle(HUD, {BoxX, BaseY}, mWidth,
                                        nameBoxHeight, COLOR_BLACKHP);

                    // Váº½ TÃªn tá»± Äá»ng canh giá»¯a khung Äen
                    float CenterX = BoxX + (mWidth / 2.0f);
                    float CenterY = BaseY + (nameBoxHeight / 2.0f);
                    DrawText(HUD, wsName, FVector2D(CenterX, CenterY),
                             COLOR_WHITE, true);

                    BaseY -= 2.0f; // Äá»m 2px cho thÃ nh pháº§n phÃ­a trÃªn
                  }

                  // 2. Váº¼ THANH MÃU (Váº½ thá»© hai -> Náº±m ÄÃ¨ lÃªn trÃªn khung TÃªn)
                  if (Config.ESPMenu.Health) {
                    float mHeighthp = mWidth * 0.05f;
                    BaseY -= mHeighthp; // Äáº©y tá»a Äá» Y cao lÃªn tiáº¿p

                    float CurHP = std::max(
                        0.f, std::min(Player->Health, Player->HealthMax));
                    float MaxHP = Player->HealthMax;

                    if (CurHP == 0 && !Player->bDead) {
                      CurHP = Player->NearDeathBreath;
                      if (Player->NearDeatchComponent) {
                        MaxHP = Player->NearDeatchComponent->BreathMax;
                      }
                    }

                    FLinearColor CurrentHPColor = visCol;
                    if (CurHP == 0 && !Player->bDead) {
                      CurrentHPColor = {0.63f, 0.82f, 0.42f, 0.75f};
                    }

                    // Váº½ thanh chá»©a pháº§n mÃ¡u cÃ²n láº¡i
                    DrawFilledRectangle(HUD, {BoxX, BaseY},
                                        (CurHP * mWidth / MaxHP), mHeighthp,
                                        CurrentHPColor);

                    // Váº½ viá»n ngoÃ i vÃ  váº¡ch chia Ã´ mÃ¡u
                    DrawRectangle(HUD, {BoxX, BaseY}, mWidth, mHeighthp, 1.4f,
                                  {0, 0, 0, 0.6});
                    DrawRectangle(HUD, {BoxX + 40, BaseY}, mWidth - 40,
                                  mHeighthp, 1.4f, {0, 0, 0, 0.6});
                    DrawRectangle(HUD, {BoxX + 80, BaseY}, mWidth - 80,
                                  mHeighthp, 1.4f, {0, 0, 0, 0.6});
                    DrawRectangle(HUD, {BoxX + 120, BaseY}, mWidth - 120,
                                  mHeighthp, 1.4f, {0, 0, 0, 0.6});

                    BaseY -= 4.0f; // Äá»m 4px cho thÃ nh pháº§n khoáº£ng cÃ¡ch
                  }

                  if (Config.ESPMenu.TeamID) {
                    std::wstring teamid =
                        L"[" + std::to_wstring(Player->TeamID) + L"]";

                    tslFont->LegacyFontSize =
                        max(10, 13 - (int)(Distance / 90));

                    // MÆ°á»£n size chá»¯ chung Äá» cÄn chá»nh chÃ­nh xÃ¡c chiá»u cao
                    float tempW, txtHeight;
                    HUD->GetTextSize(Player->PlayerName, tslFont, 1.f, &tempW,
                                     &txtHeight);

                    BaseY -= (txtHeight /
                              2.0f); // Tá»± Äá»ng Äáº©y tÃ¢m Y lÃªn khá»p vá»i font

                    // ÄÃ£ bá» tá»a Äá» lá»ch trÃ¡i (-35.0f), giá» ID Team sáº½ tá»± Äá»ng
                    // canh tháº³ng Äá»©ng ngay giá»¯a Äá»nh Äáº§u
                    DrawOutlinedText(HUD, teamid, FVector2D(HeadSc.X, BaseY),
                                     COLOR_GREEN, COLOR_BLACK, true);
                  }
                  if (Config.ESPMenu.Distance) {
                    std::wstring distance;
                    distance = std::to_wstring((int)Distance) + L"M";
                    tslFont->LegacyFontSize = 12.f;
                    DrawOutlinedText(HUD, FString(distance),
                                     FVector2D(RootSc.X - 1, (RootSc.Y + 18)),
                                     COLOR_WHITE, COLOR_BLACK, true);
                  }
                  // =======================================================
                  if (Config.ESPMenu.Weapon) {
                    auto WeaponManagerComponent =
                        Player->WeaponManagerComponent;
                    if (WeaponManagerComponent) {
                      {
                        auto CurrentWeaponReplicated =
                            (ASTExtraShootWeapon *)
                                WeaponManagerComponent->CurrentWeaponReplicated;
                        if (CurrentWeaponReplicated) {
                          auto WeaponId =
                              (int)CurrentWeaponReplicated->GetWeaponID();
                          if (WeaponId) {

                            std::wstring s;
                            s += CurrentWeaponReplicated->GetWeaponName()
                                     .ToWString();
                            robotoFont->LegacyFontSize = 9.2f;
                            DrawOutlinedText(
                                HUD, FString(s),
                                FVector2D(HeadSc.X - 1, (HeadSc.Y - 7)),
                                FLinearColor(1.0, 0.4980392156862745, 0.0, 1.0),
                                COLOR_BLACK, true);
                          }
                        }
                      }
                    }
                  }
                }
              }
              if (Config.ESPMenu.Enemies) {
                std::wstring numi;

                if (totalEnemies + totalBots > 0) {
                  numi = L"PLAYER : [" + std::to_wstring((int)totalEnemies) +
                         L"] " + L"â BOT: [" + std::to_wstring((int)totalBots) +
                         L"]                ";
                } else {
                  numi = L"â CLEAR â";
                }

                tslFont->LegacyFontSize = 20;
                DrawTextcan(HUD, FString(numi), FVector2D(screenWidth / 2, 110),
                            COLOR_GREEN, COLOR_BLACK);
              }
              {
                if (localPlayer) {
                  if (preferences.Config.SilentAim.AimBot) {

                    // Gá»i hÃ m tÃ¬m má»¥c tiÃªu (Äáº£m báº£o hÃ m nÃ y tráº£ vá»
                    // ASTExtraPlayerCharacter*)
                    ASTExtraPlayerCharacter *Target = GetTargetForAimBotByFOV();

                    if (Target) {
                      // Khai bÃ¡o UMC (Cáº§n thiáº¿t Äá» tÃ­nh toÃ¡n gÃ³c)
                      UKismetMathLibrary *UMC = (UKismetMathLibrary *)
                          UKismetMathLibrary::StaticClass();

                      bool triggerOk = false;

                      float DistanceM = g_LocalPlayer->GetDistanceTo(Target) /
                                        100.0f; // Khoáº£ng cÃ¡ch mÃ©t

                      // Náº¿u lÃ  sÃºng thÆ°á»ng (AR/SMG...): Theo cÃ i Äáº·t Menu
                      if (chedoaim == 0)
                        triggerOk = true; // LuÃ´n Aim
                      else if (chedoaim == 1)
                        triggerOk = g_LocalPlayer->bIsWeaponFiring;
                      else if (chedoaim == 2)
                        triggerOk = g_LocalPlayer->bIsGunADS;
                      else if (chedoaim == 3)
                        triggerOk = g_LocalPlayer->bIsWeaponFiring &&
                                    g_LocalPlayer->bIsGunADS;
                      else if (chedoaim == 4)
                        triggerOk = g_LocalPlayer->bIsWeaponFiring ||
                                    g_LocalPlayer->bIsGunADS;

                      // --- 3. THá»°C HIá»N AIM ---
                      if (triggerOk) {
                        FVector targetAimPos =
                            Target->GetBonePos("Head", {}); // Máº·c Äá»nh Head

                        // Chá»nh vá» trÃ­ (Head/Neck/Chest...)
                        if (Istargets == 0)
                          targetAimPos = Target->GetHeadLocation(true);
                        else if (Istargets == 1)
                          targetAimPos.Z -= 0.5f;
                        else if (Istargets == 2)
                          targetAimPos.Z -= 30.0f;
                        else if (Istargets == 3)
                          targetAimPos.Z -= 45.0f;

                        // PREDICTION (Dá»± ÄoÃ¡n)
                        if (preferences.Config.SilentAim.Prediction) {
                          if (IsValidAddress((kaddr)g_LocalPlayer
                                                 ->WeaponManagerComponent)) {
                            auto WeapComp =
                                g_LocalPlayer->WeaponManagerComponent;
                            if (IsValidAddress(
                                    (kaddr)WeapComp->CurrentWeaponReplicated)) {
                              auto CurWeap =
                                  (ASTExtraShootWeapon *)
                                      WeapComp->CurrentWeaponReplicated;
                              if (IsValidAddress(
                                      (kaddr)CurWeap->ShootWeaponComponent)) {
                                auto ShootEnt =
                                    CurWeap->ShootWeaponComponent
                                        ->ShootWeaponEntityComponent;

                                // Check BulletSpeed > 0 Äá» trÃ¡nh Crash chia
                                // cho
                                // 0
                                if (IsValidAddress((kaddr)ShootEnt) &&
                                    ShootEnt->BulletFireSpeed > 0) {
                                  FVector Velocity = FVector(0, 0, 0);
                                  if (Target->CurrentVehicle)
                                    Velocity =
                                        Target->CurrentVehicle
                                            ->ReplicatedMovement.LinearVelocity;
                                  else
                                    Velocity =
                                        Target->ReplicatedMovement
                                            .LinearVelocity; // Fix crash
                                                             // GetVelocity

                                  float DistRaw =
                                      g_LocalPlayer->GetDistanceTo(Target);
                                  float Time =
                                      DistRaw / ShootEnt->BulletFireSpeed;
                                  targetAimPos = UMC->Add_VectorVector(
                                      targetAimPos, UMC->Multiply_VectorFloat(
                                                        Velocity, Time));
                                }
                              }
                            }
                          }
                        }

                        // RECOIL CONTROL
                        if (g_LocalPlayer->bIsWeaponFiring &&
                            IsAimBotRecc > 0) {
                          targetAimPos.Z -= DistanceM * IsAimBotRecc;
                        }

                        // TÃNH TOÃN GÃC & DI CHUYá»N TÃM
                        FVector CamLoc = g_PlayerController->PlayerCameraManager
                                             ->CameraCache.POV.Location;
                        FRotator CamRot =
                            g_PlayerController->PlayerCameraManager->CameraCache
                                .POV.Rotation;

                        FVector fDir =
                            UMC->Subtract_VectorVector(targetAimPos, CamLoc);
                        FRotator AimRot = UMC->Conv_VectorToRotator(fDir);

                        // TÃ­nh Delta
                        FRotator Delta;
                        Delta.Pitch = AimRot.Pitch - CamRot.Pitch;
                        Delta.Yaw = AimRot.Yaw - CamRot.Yaw;
                        Delta.Roll = 0.f;

                        // Chuáº©n hÃ³a gÃ³c (Ráº¥t quan trá»ng)
                        IMGUI_GOD(Delta);

                        // Di chuyá»n tÃ¢m (Aim)
                        if (AimBotSpeed > 0) {
                          g_LocalPlayer->AddControllerYawInput(Delta.Yaw /
                                                               AimBotSpeed);
                          g_LocalPlayer->AddControllerPitchInput(Delta.Pitch /
                                                                 AimBotSpeed);
                        }
                      }
                    }
                  }
                }
              }
            }
          }
        }

        UGameplayStatics *gGameplayStatics =
            (UGameplayStatics *)UGameplayStatics::StaticClass();

        if (Config.ESPMenu.GrenadeWarning) {
          std::vector<ASTExtraGrenadeBase *> GrenadeBase;
          GetAllActors(GrenadeBase);

          for (auto Grenade : GrenadeBase) {
            if (!Grenade) {
              continue;
            }

            if (Grenade->ItemDefineID.TypeSpecificID == 602002) {
              continue;
            }

            auto GrenadeWorldLocation = Grenade->K2_GetActorLocation();

            float gDistance = Grenade->GetDistanceTo(localPlayer) / 100.f;

            if (gDistance <= 100.f) {

              tslFont->LegacyFontSize = max(6, 15 - (int)(gDistance / 100.f));
              float txtWidth, txtHeight;
              std::wstring grenadetext = (L"<BOOM>");

              HUD->GetTextSize(grenadetext, tslFont, 1.f, &txtWidth,
                               &txtHeight);
              FVector2D Location;
              if (W2S(GrenadeWorldLocation, &Location)) {
                DrawOutlinedText(HUD, FString(grenadetext),
                                 FVector2D(Location.X, Location.Y + 34),
                                 COLOR_RED, COLOR_BLACK, true);
              }
              tslFont->LegacyFontSize = TSL_FONT_DEFAULT_SIZE;

              if (gDistance < 10) {
                std::wstring gwarn;
                gwarn = std::wstring(L"! RUN !");
                tslFont->LegacyFontSize = 40;
                DrawOutlinedText(
                    HUD, FString(gwarn),
                    FVector2D(screenWidth / 2, screenHeight / 2 - 100),
                    COLOR_RED, COLOR_BLACK, true);
                tslFont->LegacyFontSize = TSL_FONT_DEFAULT_SIZE;
              }

              FVector bbOrigin = GrenadeWorldLocation;
              FVector bbExtends(10, 10, 10);
              FVector bbExtends2(10, 10, 3);

              bbOrigin -= bbExtends / 2;
              FVector one = bbOrigin;
              FVector two = bbOrigin;
              two.X += bbExtends.X;
              FVector three = bbOrigin;
              three.X += bbExtends.X;
              three.Y += bbExtends.Y;
              FVector four = bbOrigin;
              four.Y += bbExtends.Y;

              FVector five = one;
              five.Z += bbExtends.Z;
              FVector six = two;
              six.Z += bbExtends.Z;
              FVector seven = three;
              seven.Z += bbExtends.Z;
              FVector eight = four;
              eight.Z += bbExtends.Z;

              FVector2D s1, s2, s3, s4, s5, s6, s7, s8, sgiua;
              FVector2D grenadePos;

              FVector bbOrigin2 = GrenadeWorldLocation;
              bbOrigin2 -= bbExtends2 / 2;
              FVector giua = bbOrigin2;
              giua.X += bbExtends2.X;

              if (W2S(one, &s1) && W2S(two, &s2) && W2S(three, &s3) &&
                  W2S(four, &s4) && W2S(five, &s5) && W2S(six, &s6) &&
                  W2S(seven, &s7) && W2S(eight, &s8) && W2S(giua, &sgiua) &&
                  W2S(GrenadeWorldLocation, &grenadePos)) {

                DrawLine(HUD, s1, s2, 1.3f, COLOR_RED);
                DrawLine(HUD, s2, s3, 1.3f, COLOR_RED);
                DrawLine(HUD, s3, s4, 1.3f, COLOR_RED);
                DrawLine(HUD, s4, s1, 1.3f, COLOR_RED);
                DrawLine(HUD, s5, s6, 1.3f, COLOR_RED);
                DrawLine(HUD, s6, s7, 1.3f, COLOR_RED);
                DrawLine(HUD, s7, s8, 1.3f, COLOR_RED);
                DrawLine(HUD, s8, s5, 1.3f, COLOR_RED);
                DrawLine(HUD, s1, s5, 1.3f, COLOR_RED);
                DrawLine(HUD, s2, s6, 1.3f, COLOR_RED);
                DrawLine(HUD, s3, s7, 1.3f, COLOR_RED);
                DrawLine(HUD, s4, s8, 1.3f, COLOR_RED);
              }
            }
          }
          GrenadeBase.clear();
        }
      }
      g_LocalPlayer = localPlayer;
      g_PlayerController = localPlayerController;
    }
  }
}

std::wstring NStoWS(NSString *Str) {
  NSStringEncoding pEncode =
      CFStringConvertEncodingToNSStringEncoding(kCFStringEncodingUTF32LE);
  NSData *pSData = [Str dataUsingEncoding:pEncode];
  return std::wstring((wchar_t *)[pSData bytes],
                      [pSData length] / sizeof(wchar_t));
}
NSString *WStoNS(const std::wstring &Str) {
  NSString *pString =
      [[NSString alloc] initWithBytes:(char *)Str.data()
                               length:Str.size() * sizeof(wchar_t)
                             encoding:CFStringConvertEncodingToNSStringEncoding(
                                          kCFStringEncodingUTF32LE)];
  return pString;
}

void *(*oProcessEvent)(UObject *pObj, UFunction *pFunc, void *pArgs);
void *hkProcessEvent(UObject *pObj, UFunction *pFunc, void *pArgs) {
  if (pFunc) {
    if (pFunc->GetFullName() == ("Function Engine.HUD.ReceiveDrawHUD")) {
      AHUD *pHUD = (AHUD *)pObj;
      if (pHUD) {
        auto Params = (AHUD_ReceiveDrawHUD_Params *)pArgs;
        if (Params) {
          RenderESP(pHUD, Params->SizeX, Params->SizeY);
          screenWidth = Params->SizeX;
          screenHeight = Params->SizeY;
        }
      }
    }
  }
  return oProcessEvent(pObj, pFunc, pArgs);
}

void *RTL_language() {

  auto MAIN = (FUObjectArray *)(obbbbl());
  auto gobjects = MAIN->ObjObjects;
  for (int i = 0; i < gobjects.Num(); i++)
    if (auto obj = gobjects.GetByIndex(i)) {
      if (obj->IsA(AHUD::StaticClass())) {
        auto HUD = (AHUD *)obj;
        int its = 76;
        auto VTable = (void **)HUD->VTable;
        if (VTable && (VTable[its] != hkProcessEvent)) {
          oProcessEvent = decltype(oProcessEvent)(VTable[its]);
          VTable[its] = (void *)hkProcessEvent;
        }
      }
      if (obj->IsA(ASTExtraPlayerController::StaticClass())) {
        auto HUD = (ASTExtraPlayerController *)obj;
        int its = 76;
        auto VTable = (void **)HUD->VTable;
        if (VTable && (VTable[its] != hkProcessEvent)) {
          oProcessEvent = decltype(oProcessEvent)(VTable[its]);
          VTable[its] = (void *)hkProcessEvent;
        }
      }
    }
  return 0;
}

#define hook GaYSSS9aAL

#define hook GaYSSS9aAL

+ (void)load {
  FName::GNames = GetGNames();
  while (!FName::GNames) {
    FName::GNames = GetGNames();
    sleep(1);
  }
// --- ANTIBAN PATCHES (anogs) ---

// 1. ÐÐ»ÑÑÐ¸Ð¼ Ð¿Ð¾Ð»ÑÑÐµÐ½Ð¸Ðµ Ð´Ð°Ð½Ð½ÑÑ/ÐºÐ¾Ð¼Ð°Ð½Ð´ Ð¾Ñ Ð°Ð½ÑÐ¸ÑÐ¸ÑÐ° (AnoSDKOnRecvData)
// ÐÐ´ÑÐµÑ Ñ ÑÐ¾ÑÐ¾: 0xF1114
// --- ANTIBAN PATCHES (anogs) ---



  UObject::GUObjectArray = (FUObjectArray *)(obbbbl());

  while (!UObject::GUObjectArray) {
    UObject::GUObjectArray = (FUObjectArray *)(obbbbl());
    sleep(1);
  }

  dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(5 * NSEC_PER_SEC)),
                 dispatch_get_main_queue(), ^{
                   [self load1];
                 });
}
+ (void)load1 {
  dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(5 * NSEC_PER_SEC)),
                 dispatch_get_main_queue(), ^{
                   RTL_language();
                 });
}
__attribute__((constructor)) void _init() { pthread_t t; }

@end