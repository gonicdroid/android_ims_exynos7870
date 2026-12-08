.class public Lcom/sec/internal/ims/config/adapters/DialogAdapter;
.super Landroid/os/Handler;
.source "DialogAdapter.java"

# interfaces
.implements Lcom/sec/internal/ims/config/interfaces/IDialogAdapter;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/internal/ims/config/adapters/DialogAdapter$Receiver;,
        Lcom/sec/internal/ims/config/adapters/DialogAdapter$DialogNotiReceiver;
    }
.end annotation


# static fields
.field public static final CANCEL_TC_NOTIFICATION:Ljava/lang/String; = "com.samsung.rcs.framework.dialogadapter.action.CANCEL_TC_NOTIFICATION"

.field static final HANDLE_CREATE_SENSITIVE_API:I = 0x3

.field static final HANDLE_CREATE_SHOW_ACCEPT_REJECT:I = 0x0

.field static final HANDLE_CREATE_SHOW_AUTOCONFIG:I = 0x5

.field static final HANDLE_CREATE_SHOW_MSISDN:I = 0x2

.field static final HANDLE_CREATE_SHOW_OTP:I = 0x1

.field static final HANDLE_GET_OTP_TIMEOUT:I = 0x4

.field static final HANDLE_SIM_STATE_ABSENT:I = 0x6

.field static final KEY_PHONE_ID:Ljava/lang/String; = "phone_id"

.field private static final LOG_TAG:Ljava/lang/String;

.field static final RCS_MSISDN_PROMPT_NOTIFICATION:I = 0x3636a01

.field static final RCS_TC_NOTIFICATION:I = 0xa807ad

.field public static final SHOW_MSISDN_POPUP:Ljava/lang/String; = "com.samsung.rcs.framework.dialogadapter.action.SHOW_MSISDN_POPUP"

.field public static final SHOW_TC_POPUP:Ljava/lang/String; = "com.samsung.rcs.framework.dialogadapter.action.SHOW_TC_POPUP"

.field public static SP_SENSITIVE_API:Ljava/lang/String;


# instance fields
.field private mAccept:Ljava/lang/String;

.field private mAcceptReject:Z

.field private mApiName:Ljava/lang/String;

.field private final mContext:Landroid/content/Context;

.field private mCountryCode:Ljava/lang/String;

.field private mDialog:Landroid/app/AlertDialog;

.field private mDialogNotiReceiver:Lcom/sec/internal/ims/config/adapters/DialogAdapter$DialogNotiReceiver;

.field private mMessage:Ljava/lang/String;

.field private mMsisdn:Ljava/lang/String;

.field private mNextCancel:Z

.field private mNotificationManager:Landroid/app/NotificationManager;

.field private mPhoneId:I

.field private mReceiver:Lcom/sec/internal/ims/config/adapters/DialogAdapter$Receiver;

.field private mReject:Ljava/lang/String;

.field private final mSemaphore:Ljava/util/concurrent/Semaphore;

.field private mSkip:Z

.field public mTcPopupFlag:Z

.field private mTelephony:Lcom/sec/internal/ims/util/os/ITelephonyManager;

.field private mTitle:Ljava/lang/String;

.field private mYesNo:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 69
    const-class v0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->LOG_TAG:Ljava/lang/String;

    .line 97
    const-string v0, "ims_sen_api"

    sput-object v0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->SP_SENSITIVE_API:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/Handler;)V
    .locals 3
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "handler"    # Landroid/os/Handler;

    .line 126
    invoke-virtual {p2}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 87
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mTcPopupFlag:Z

    .line 95
    const-string v1, ""

    iput-object v1, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mApiName:Ljava/lang/String;

    .line 100
    new-instance v2, Ljava/util/concurrent/Semaphore;

    invoke-direct {v2, v0}, Ljava/util/concurrent/Semaphore;-><init>(I)V

    iput-object v2, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mSemaphore:Ljava/util/concurrent/Semaphore;

    .line 102
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mDialog:Landroid/app/AlertDialog;

    .line 103
    iput-object v2, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mTitle:Ljava/lang/String;

    .line 104
    iput-object v2, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mMessage:Ljava/lang/String;

    .line 105
    iput-object v2, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mAccept:Ljava/lang/String;

    .line 106
    iput-object v2, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mReject:Ljava/lang/String;

    .line 107
    iput v0, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mPhoneId:I

    .line 108
    iput-object v2, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mCountryCode:Ljava/lang/String;

    .line 109
    iput-boolean v0, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mAcceptReject:Z

    .line 111
    iput-boolean v0, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mYesNo:Z

    .line 112
    iput-boolean v0, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mNextCancel:Z

    .line 113
    iput-boolean v0, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mSkip:Z

    .line 115
    iput-object v1, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mMsisdn:Ljava/lang/String;

    .line 118
    iput-object v2, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mTelephony:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    .line 144
    new-instance v0, Lcom/sec/internal/ims/config/adapters/DialogAdapter$DialogNotiReceiver;

    invoke-direct {v0, p0, v2}, Lcom/sec/internal/ims/config/adapters/DialogAdapter$DialogNotiReceiver;-><init>(Lcom/sec/internal/ims/config/adapters/DialogAdapter;Lcom/sec/internal/ims/config/adapters/DialogAdapter$1;)V

    iput-object v0, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mDialogNotiReceiver:Lcom/sec/internal/ims/config/adapters/DialogAdapter$DialogNotiReceiver;

    .line 169
    new-instance v0, Lcom/sec/internal/ims/config/adapters/DialogAdapter$Receiver;

    invoke-direct {v0, p0}, Lcom/sec/internal/ims/config/adapters/DialogAdapter$Receiver;-><init>(Lcom/sec/internal/ims/config/adapters/DialogAdapter;)V

    iput-object v0, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mReceiver:Lcom/sec/internal/ims/config/adapters/DialogAdapter$Receiver;

    .line 127
    sget-object v0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Init DialogAdapter"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 128
    iput-object p1, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mContext:Landroid/content/Context;

    .line 129
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mContext:Landroid/content/Context;

    const-string v1, "notification"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    iput-object v0, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mNotificationManager:Landroid/app/NotificationManager;

    .line 131
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/sec/internal/ims/util/os/TelephonyManagerWrapper;->getInstance(Landroid/content/Context;)Lcom/sec/internal/ims/util/os/ITelephonyManager;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mTelephony:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    .line 132
    invoke-direct {p0}, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->registerReceivers()V

    .line 133
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/Handler;I)V
    .locals 0
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "handler"    # Landroid/os/Handler;
    .param p3, "phoneId"    # I

    .line 121
    invoke-direct {p0, p1, p2}, Lcom/sec/internal/ims/config/adapters/DialogAdapter;-><init>(Landroid/content/Context;Landroid/os/Handler;)V

    .line 122
    iput p3, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mPhoneId:I

    .line 123
    return-void
.end method

.method static synthetic access$100()Ljava/lang/String;
    .locals 1

    .line 68
    sget-object v0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1000(Lcom/sec/internal/ims/config/adapters/DialogAdapter;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/DialogAdapter;

    .line 68
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mCountryCode:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1102(Lcom/sec/internal/ims/config/adapters/DialogAdapter;Ljava/lang/String;)Ljava/lang/String;
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/DialogAdapter;
    .param p1, "x1"    # Ljava/lang/String;

    .line 68
    iput-object p1, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mMsisdn:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1202(Lcom/sec/internal/ims/config/adapters/DialogAdapter;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/DialogAdapter;
    .param p1, "x1"    # Z

    .line 68
    iput-boolean p1, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mYesNo:Z

    return p1
.end method

.method static synthetic access$1302(Lcom/sec/internal/ims/config/adapters/DialogAdapter;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/DialogAdapter;
    .param p1, "x1"    # Z

    .line 68
    iput-boolean p1, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mSkip:Z

    return p1
.end method

.method static synthetic access$1400(Lcom/sec/internal/ims/config/adapters/DialogAdapter;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/DialogAdapter;

    .line 68
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mApiName:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1502(Lcom/sec/internal/ims/config/adapters/DialogAdapter;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/DialogAdapter;
    .param p1, "x1"    # Z

    .line 68
    iput-boolean p1, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mNextCancel:Z

    return p1
.end method

.method static synthetic access$200(Lcom/sec/internal/ims/config/adapters/DialogAdapter;)I
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/DialogAdapter;

    .line 68
    iget v0, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mPhoneId:I

    return v0
.end method

.method static synthetic access$300(Lcom/sec/internal/ims/config/adapters/DialogAdapter;)Landroid/app/NotificationManager;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/DialogAdapter;

    .line 68
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mNotificationManager:Landroid/app/NotificationManager;

    return-object v0
.end method

.method static synthetic access$400(Lcom/sec/internal/ims/config/adapters/DialogAdapter;)Lcom/sec/internal/ims/util/os/ITelephonyManager;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/DialogAdapter;

    .line 68
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mTelephony:Lcom/sec/internal/ims/util/os/ITelephonyManager;

    return-object v0
.end method

.method static synthetic access$500(Lcom/sec/internal/ims/config/adapters/DialogAdapter;)Landroid/app/AlertDialog;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/DialogAdapter;

    .line 68
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mDialog:Landroid/app/AlertDialog;

    return-object v0
.end method

.method static synthetic access$600(Lcom/sec/internal/ims/config/adapters/DialogAdapter;)Landroid/content/Context;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/DialogAdapter;

    .line 68
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic access$702(Lcom/sec/internal/ims/config/adapters/DialogAdapter;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/DialogAdapter;
    .param p1, "x1"    # Z

    .line 68
    iput-boolean p1, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mAcceptReject:Z

    return p1
.end method

.method static synthetic access$800(Lcom/sec/internal/ims/config/adapters/DialogAdapter;Ljava/lang/String;)Z
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/DialogAdapter;
    .param p1, "x1"    # Ljava/lang/String;

    .line 68
    invoke-direct {p0, p1}, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->shallRcsRegisterByDefault(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method static synthetic access$900(Lcom/sec/internal/ims/config/adapters/DialogAdapter;)Ljava/util/concurrent/Semaphore;
    .locals 1
    .param p0, "x0"    # Lcom/sec/internal/ims/config/adapters/DialogAdapter;

    .line 68
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mSemaphore:Ljava/util/concurrent/Semaphore;

    return-object v0
.end method

.method private createAcceptRejectBuilder(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/app/AlertDialog$Builder;
    .locals 9
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "title"    # Ljava/lang/String;
    .param p3, "message"    # Ljava/lang/String;
    .param p4, "accept"    # Ljava/lang/String;
    .param p5, "reject"    # Ljava/lang/String;

    .line 538
    new-instance v0, Landroid/app/AlertDialog$Builder;

    const v1, 0x10302d2

    invoke-direct {v0, p1, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    .line 541
    .local v0, "builder":Landroid/app/AlertDialog$Builder;
    iget-object v1, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mContext:Landroid/content/Context;

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    .line 542
    .local v1, "factory":Landroid/view/LayoutInflater;
    const v2, 0x7f040004

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ScrollView;

    .line 543
    .local v2, "scrollView":Landroid/widget/ScrollView;
    const v3, 0x7f020006

    invoke-virtual {v2, v3}, Landroid/widget/ScrollView;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout;

    .line 544
    .local v3, "linearLayout":Landroid/widget/LinearLayout;
    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 546
    if-eqz p2, :cond_0

    .line 547
    invoke-virtual {v0, p2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 550
    :cond_0
    const v4, 0x7f020005

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    .line 551
    .local v4, "msg":Landroid/widget/TextView;
    if-eqz p3, :cond_1

    .line 552
    new-instance v5, Lcom/sec/internal/ims/config/adapters/DialogAdapter$1;

    invoke-direct {v5, p0}, Lcom/sec/internal/ims/config/adapters/DialogAdapter$1;-><init>(Lcom/sec/internal/ims/config/adapters/DialogAdapter;)V

    invoke-static {v4, p3, v5}, Lcom/sec/internal/ims/util/userconsent/HyperlinkUtils;->processLinks(Landroid/widget/TextView;Ljava/lang/String;Lcom/sec/internal/ims/util/userconsent/IHyperlinkOnClickListener;)V

    .line 573
    :cond_1
    const-string v5, "1"

    invoke-virtual {v5, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    .line 574
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const v7, 0x7f06000e

    invoke-virtual {v6, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v6

    .line 575
    .local v6, "posButton":Ljava/lang/String;
    invoke-virtual {v5, p5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 576
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    const v8, 0x7f060007

    invoke-virtual {v7, v8}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v6

    .line 578
    :cond_2
    new-instance v7, Lcom/sec/internal/ims/config/adapters/DialogAdapter$2;

    invoke-direct {v7, p0, p5}, Lcom/sec/internal/ims/config/adapters/DialogAdapter$2;-><init>(Lcom/sec/internal/ims/config/adapters/DialogAdapter;Ljava/lang/String;)V

    invoke-virtual {v0, v6, v7}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 596
    .end local v6    # "posButton":Ljava/lang/String;
    :cond_3
    invoke-virtual {v5, p5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    .line 597
    nop

    .line 598
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f060010

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Lcom/sec/internal/ims/config/adapters/DialogAdapter$3;

    invoke-direct {v6, p0}, Lcom/sec/internal/ims/config/adapters/DialogAdapter$3;-><init>(Lcom/sec/internal/ims/config/adapters/DialogAdapter;)V

    .line 597
    invoke-virtual {v0, v5, v6}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 612
    :cond_4
    new-instance v5, Lcom/sec/internal/ims/config/adapters/DialogAdapter$4;

    invoke-direct {v5, p0}, Lcom/sec/internal/ims/config/adapters/DialogAdapter$4;-><init>(Lcom/sec/internal/ims/config/adapters/DialogAdapter;)V

    invoke-virtual {v0, v5}, Landroid/app/AlertDialog$Builder;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)Landroid/app/AlertDialog$Builder;

    .line 620
    return-object v0
.end method

.method private createApiBuilder(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;
    .locals 6
    .param p1, "context"    # Landroid/content/Context;

    .line 768
    new-instance v0, Landroid/app/AlertDialog$Builder;

    const v1, 0x10302d2

    invoke-direct {v0, p1, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    .line 771
    .local v0, "builder":Landroid/app/AlertDialog$Builder;
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f06001a

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 772
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f060019

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 775
    new-instance v1, Landroid/widget/CheckBox;

    invoke-direct {v1, p1}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    .line 776
    .local v1, "check":Landroid/widget/CheckBox;
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f060018

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    .line 777
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 779
    sget-object v2, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->SP_SENSITIVE_API:Ljava/lang/String;

    const/4 v3, 0x0

    invoke-virtual {p1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 781
    .local v2, "sp":Landroid/content/SharedPreferences;
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    .line 783
    .local v3, "editor":Landroid/content/SharedPreferences$Editor;
    nop

    .line 784
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f060012

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lcom/sec/internal/ims/config/adapters/DialogAdapter$11;

    invoke-direct {v5, p0, v1, v3}, Lcom/sec/internal/ims/config/adapters/DialogAdapter$11;-><init>(Lcom/sec/internal/ims/config/adapters/DialogAdapter;Landroid/widget/CheckBox;Landroid/content/SharedPreferences$Editor;)V

    .line 783
    invoke-virtual {v0, v4, v5}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 797
    nop

    .line 798
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f06000d

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lcom/sec/internal/ims/config/adapters/DialogAdapter$12;

    invoke-direct {v5, p0, v3}, Lcom/sec/internal/ims/config/adapters/DialogAdapter$12;-><init>(Lcom/sec/internal/ims/config/adapters/DialogAdapter;Landroid/content/SharedPreferences$Editor;)V

    .line 797
    invoke-virtual {v0, v4, v5}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 808
    return-object v0
.end method

.method private createAutoconfigBuilder(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;
    .locals 3
    .param p1, "context"    # Landroid/content/Context;

    .line 812
    new-instance v0, Landroid/app/AlertDialog$Builder;

    const v1, 0x10302d2

    invoke-direct {v0, p1, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    .line 815
    .local v0, "builder":Landroid/app/AlertDialog$Builder;
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f06000b

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 818
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f060008

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 821
    nop

    .line 822
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f06000c

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/sec/internal/ims/config/adapters/DialogAdapter$13;

    invoke-direct {v2, p0}, Lcom/sec/internal/ims/config/adapters/DialogAdapter$13;-><init>(Lcom/sec/internal/ims/config/adapters/DialogAdapter;)V

    .line 821
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 833
    nop

    .line 834
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f060009

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/sec/internal/ims/config/adapters/DialogAdapter$14;

    invoke-direct {v2, p0}, Lcom/sec/internal/ims/config/adapters/DialogAdapter$14;-><init>(Lcom/sec/internal/ims/config/adapters/DialogAdapter;)V

    .line 833
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 844
    return-object v0
.end method

.method private createMsisdnBuilder(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;
    .locals 10
    .param p1, "context"    # Landroid/content/Context;

    .line 667
    new-instance v0, Landroid/app/AlertDialog$Builder;

    const v1, 0x10302d2

    invoke-direct {v0, p1, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    .line 670
    .local v0, "builder":Landroid/app/AlertDialog$Builder;
    invoke-static {}, Lcom/sec/internal/ims/rcs/util/RcsUtils$DualRcs;->isDualRcsReg()Z

    move-result v1

    const v2, 0x7f06000b

    if-eqz v1, :cond_0

    .line 671
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "[SIM"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mPhoneId:I

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    goto :goto_0

    .line 674
    :cond_0
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 678
    :goto_0
    iget-object v1, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mContext:Landroid/content/Context;

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    .line 679
    .local v1, "factory":Landroid/view/LayoutInflater;
    const v2, 0x7f040004

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ScrollView;

    .line 680
    .local v2, "scrollView":Landroid/widget/ScrollView;
    const v4, 0x7f020006

    invoke-virtual {v2, v4}, Landroid/widget/ScrollView;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/LinearLayout;

    .line 682
    .local v4, "linearLayout":Landroid/widget/LinearLayout;
    const v5, 0x7f040005

    invoke-virtual {v1, v5, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v3

    .line 684
    .local v3, "inputBoxWithLabel":Landroid/view/View;
    const v5, 0x7f020005

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    .line 685
    .local v5, "message":Landroid/widget/TextView;
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const v7, 0x7f06000a

    invoke-virtual {v6, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 688
    const v6, 0x7f020001

    invoke-virtual {v3, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/EditText;

    .line 689
    .local v6, "input":Landroid/widget/EditText;
    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 691
    iget-object v7, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mMsisdn:Ljava/lang/String;

    const-string v8, ""

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_1

    iget-object v7, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mMsisdn:Ljava/lang/String;

    const-string/jumbo v8, "skip"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_1

    .line 692
    iget-object v7, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mMsisdn:Ljava/lang/String;

    invoke-virtual {v6, v7}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 695
    :cond_1
    const/4 v7, 0x3

    invoke-virtual {v6, v7}, Landroid/widget/EditText;->setInputType(I)V

    .line 696
    new-instance v7, Lcom/sec/internal/ims/config/adapters/DialogAdapter$7;

    invoke-direct {v7, p0}, Lcom/sec/internal/ims/config/adapters/DialogAdapter$7;-><init>(Lcom/sec/internal/ims/config/adapters/DialogAdapter;)V

    invoke-virtual {v6, v7}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 716
    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 718
    nop

    .line 719
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    const v8, 0x7f060012

    invoke-virtual {v7, v8}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Lcom/sec/internal/ims/config/adapters/DialogAdapter$8;

    invoke-direct {v8, p0, v6}, Lcom/sec/internal/ims/config/adapters/DialogAdapter$8;-><init>(Lcom/sec/internal/ims/config/adapters/DialogAdapter;Landroid/widget/EditText;)V

    .line 718
    invoke-virtual {v0, v7, v8}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 733
    iget v7, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mPhoneId:I

    invoke-static {v7}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v7

    .line 734
    .local v7, "mno":Lcom/sec/internal/ims/util/Mno;
    invoke-direct {p0}, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->isEnableUPInImsprofile()Z

    move-result v8

    if-eqz v8, :cond_2

    invoke-virtual {v7}, Lcom/sec/internal/ims/util/Mno;->isVodafone()Z

    move-result v8

    if-nez v8, :cond_3

    .line 735
    :cond_2
    nop

    .line 736
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    const v9, 0x7f06000d

    invoke-virtual {v8, v9}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v8

    new-instance v9, Lcom/sec/internal/ims/config/adapters/DialogAdapter$9;

    invoke-direct {v9, p0}, Lcom/sec/internal/ims/config/adapters/DialogAdapter$9;-><init>(Lcom/sec/internal/ims/config/adapters/DialogAdapter;)V

    .line 735
    invoke-virtual {v0, v8, v9}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 749
    :cond_3
    invoke-direct {p0}, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->isEnableUPInImsprofile()Z

    move-result v8

    if-eqz v8, :cond_4

    .line 750
    nop

    .line 751
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    const v9, 0x7f060011

    invoke-virtual {v8, v9}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v8

    new-instance v9, Lcom/sec/internal/ims/config/adapters/DialogAdapter$10;

    invoke-direct {v9, p0}, Lcom/sec/internal/ims/config/adapters/DialogAdapter$10;-><init>(Lcom/sec/internal/ims/config/adapters/DialogAdapter;)V

    .line 750
    invoke-virtual {v0, v8, v9}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 764
    :cond_4
    return-object v0
.end method

.method private createOtpBuilder(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;
    .locals 4
    .param p1, "context"    # Landroid/content/Context;

    .line 624
    new-instance v0, Landroid/app/AlertDialog$Builder;

    const v1, 0x10302d2

    invoke-direct {v0, p1, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    .line 627
    .local v0, "builder":Landroid/app/AlertDialog$Builder;
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f06000f

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 629
    new-instance v1, Landroid/widget/EditText;

    invoke-direct {v1, p1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 630
    .local v1, "input":Landroid/widget/EditText;
    const-string/jumbo v2, "ro.build.scafe.cream"

    invoke-static {v2}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "white"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 631
    const/high16 v2, -0x1000000

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setTextColor(I)V

    .line 633
    :cond_0
    const/16 v2, 0x81

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setInputType(I)V

    .line 634
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 636
    nop

    .line 637
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f06000e

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/sec/internal/ims/config/adapters/DialogAdapter$5;

    invoke-direct {v3, p0}, Lcom/sec/internal/ims/config/adapters/DialogAdapter$5;-><init>(Lcom/sec/internal/ims/config/adapters/DialogAdapter;)V

    .line 636
    invoke-virtual {v0, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 650
    nop

    .line 651
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f060009

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/sec/internal/ims/config/adapters/DialogAdapter$6;

    invoke-direct {v3, p0}, Lcom/sec/internal/ims/config/adapters/DialogAdapter$6;-><init>(Lcom/sec/internal/ims/config/adapters/DialogAdapter;)V

    .line 650
    invoke-virtual {v0, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 663
    return-object v0
.end method

.method private isEnableUPInImsprofile()Z
    .locals 2

    .line 848
    iget v0, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mPhoneId:I

    invoke-static {v0}, Lcom/sec/internal/ims/config/ImsUtil;->getRcsProfile(I)Ljava/lang/String;

    move-result-object v0

    .line 849
    .local v0, "rcsprofile":Ljava/lang/String;
    invoke-static {v0}, Lcom/sec/ims/settings/ImsProfile;->isRcsUpProfile(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    return v1

    .line 850
    :cond_0
    const/4 v1, 0x0

    return v1
.end method

.method private isStringValid(Ljava/lang/String;)Z
    .locals 1
    .param p1, "toValidate"    # Ljava/lang/String;

    .line 372
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private registerReceivers()V
    .locals 4

    .line 136
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 137
    .local v0, "dialogNotiFilter":Landroid/content/IntentFilter;
    const-string v1, "com.samsung.rcs.framework.dialogadapter.action.SHOW_TC_POPUP"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 138
    const-string v1, "com.samsung.rcs.framework.dialogadapter.action.CANCEL_TC_NOTIFICATION"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 139
    const-string v1, "com.samsung.rcs.framework.dialogadapter.action.SHOW_MSISDN_POPUP"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 140
    iget-object v1, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mDialogNotiReceiver:Lcom/sec/internal/ims/config/adapters/DialogAdapter$DialogNotiReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 141
    iget-object v1, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mReceiver:Lcom/sec/internal/ims/config/adapters/DialogAdapter$Receiver;

    invoke-virtual {v2}, Lcom/sec/internal/ims/config/adapters/DialogAdapter$Receiver;->getIntentFilter()Landroid/content/IntentFilter;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 142
    return-void
.end method

.method private shallRcsRegisterByDefault(Ljava/lang/String;)Z
    .locals 6
    .param p1, "reject"    # Ljava/lang/String;

    .line 862
    iget v0, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mPhoneId:I

    invoke-static {v0}, Lcom/sec/internal/ims/imsservice/SimManagerFactory;->getSimMnoForPhoneId(I)Lcom/sec/internal/ims/util/Mno;

    move-result-object v0

    .line 863
    .local v0, "mno":Lcom/sec/internal/ims/util/Mno;
    const/4 v1, 0x3

    new-array v1, v1, [Lcom/sec/internal/ims/util/Mno;

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->TELEFONICA_GERMANY:Lcom/sec/internal/ims/util/Mno;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->TELEFONICA_SPAIN:Lcom/sec/internal/ims/util/Mno;

    const/4 v4, 0x1

    aput-object v2, v1, v4

    sget-object v2, Lcom/sec/internal/ims/util/Mno;->TELEFONICA_UK:Lcom/sec/internal/ims/util/Mno;

    const/4 v5, 0x2

    aput-object v2, v1, v5

    invoke-virtual {v0, v1}, Lcom/sec/internal/ims/util/Mno;->isOneOf([Lcom/sec/internal/ims/util/Mno;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 864
    const-string v1, "1"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    move v3, v4

    goto :goto_0

    :cond_0
    nop

    .line 863
    :goto_0
    return v3
.end method

.method private static shouldShowButton(Ljava/lang/String;)Z
    .locals 1
    .param p0, "toValidate"    # Ljava/lang/String;

    .line 376
    const-string v0, "1"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private showRcsNotification(ILjava/lang/String;Ljava/lang/String;)V
    .locals 8
    .param p1, "type"    # I
    .param p2, "title"    # Ljava/lang/String;
    .param p3, "message"    # Ljava/lang/String;

    .line 215
    sget-object v0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "showshowRcsNotification, type: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 216
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f060003

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 218
    .local v0, "tcNoti":Ljava/lang/String;
    iget-object v1, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mNotificationManager:Landroid/app/NotificationManager;

    new-instance v2, Landroid/app/NotificationChannel;

    const/4 v3, 0x2

    invoke-direct {v2, v0, v0, v3}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    invoke-virtual {v1, v2}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 220
    new-instance v1, Landroid/app/Notification$Builder;

    iget-object v2, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mContext:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;)V

    .line 221
    .local v1, "mBuilder":Landroid/app/Notification$Builder;
    const v2, 0x7f010001

    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    .line 222
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    .line 223
    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    .line 224
    invoke-virtual {v1, v0}, Landroid/app/Notification$Builder;->setChannelId(Ljava/lang/String;)Landroid/app/Notification$Builder;

    .line 225
    const/4 v4, 0x0

    .line 226
    .local v4, "pendingIntent":Landroid/app/PendingIntent;
    const v5, 0xa807ad

    const/high16 v6, 0x8000000

    const-string/jumbo v7, "phone_id"

    if-eq p1, v5, :cond_1

    const v2, 0x3636a01

    if-eq p1, v2, :cond_0

    .line 247
    sget-object v2, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v3, "showshowRcsNotification: unsupported type!"

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 248
    return-void

    .line 237
    :cond_0
    new-instance v2, Landroid/content/Intent;

    const-string v5, "com.samsung.rcs.framework.dialogadapter.action.SHOW_MSISDN_POPUP"

    invoke-direct {v2, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 238
    .local v2, "msisdnIntent":Landroid/content/Intent;
    iget v5, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mPhoneId:I

    invoke-virtual {v2, v7, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 239
    iget-object v5, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mContext:Landroid/content/Context;

    iget v7, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mPhoneId:I

    add-int/2addr v7, p1

    invoke-static {v5, v7, v2, v6}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v4

    .line 241
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v6}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const v7, 0x7f06000b

    invoke-virtual {v6, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " [SIM"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mPhoneId:I

    add-int/2addr v6, v3

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "]"

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    .line 243
    iget-object v3, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v5, 0x7f06000a

    invoke-virtual {v3, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    .line 245
    goto :goto_0

    .line 228
    .end local v2    # "msisdnIntent":Landroid/content/Intent;
    :cond_1
    new-instance v3, Landroid/content/Intent;

    const-string v5, "com.samsung.rcs.framework.dialogadapter.action.SHOW_TC_POPUP"

    invoke-direct {v3, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 229
    .local v3, "tcIntent":Landroid/content/Intent;
    iget v5, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mPhoneId:I

    invoke-virtual {v3, v7, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 230
    iget-object v5, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mContext:Landroid/content/Context;

    iget v7, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mPhoneId:I

    add-int/2addr v7, p1

    invoke-static {v5, v7, v3, v6}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v4

    .line 232
    invoke-static {p3, v2}, Landroid/text/Html;->fromHtml(Ljava/lang/String;I)Landroid/text/Spanned;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p3

    .line 233
    invoke-virtual {v1, p2}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    .line 234
    invoke-virtual {v1, p3}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    .line 235
    nop

    .line 250
    .end local v3    # "tcIntent":Landroid/content/Intent;
    :goto_0
    if-eqz v4, :cond_2

    .line 251
    invoke-virtual {v1, v4}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    .line 253
    :cond_2
    invoke-virtual {v1}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v2

    .line 254
    .local v2, "notification":Landroid/app/Notification;
    iget-object v3, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mNotificationManager:Landroid/app/NotificationManager;

    iget v5, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mPhoneId:I

    add-int/2addr v5, p1

    invoke-virtual {v3, v5, v2}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    .line 255
    return-void
.end method


# virtual methods
.method public cleanup()V
    .locals 2

    .line 869
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mDialogNotiReceiver:Lcom/sec/internal/ims/config/adapters/DialogAdapter$DialogNotiReceiver;

    if-eqz v0, :cond_0

    .line 870
    iget-object v1, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 872
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mReceiver:Lcom/sec/internal/ims/config/adapters/DialogAdapter$Receiver;

    if-eqz v0, :cond_1

    .line 873
    iget-object v1, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 875
    :cond_1
    return-void
.end method

.method public getAcceptReject(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 5
    .param p1, "title"    # Ljava/lang/String;
    .param p2, "message"    # Ljava/lang/String;
    .param p3, "accept"    # Ljava/lang/String;
    .param p4, "reject"    # Ljava/lang/String;

    .line 381
    iput-object p1, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mTitle:Ljava/lang/String;

    .line 382
    iput-object p2, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mMessage:Ljava/lang/String;

    .line 383
    iput-object p3, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mAccept:Ljava/lang/String;

    .line 384
    iput-object p4, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mReject:Ljava/lang/String;

    .line 386
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mTitle:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->isStringValid(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mMessage:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->isStringValid(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mAccept:Ljava/lang/String;

    .line 387
    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->shouldShowButton(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mReject:Ljava/lang/String;

    invoke-static {v0}, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->shouldShowButton(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_2

    .line 393
    :cond_0
    const v0, 0xa807ad

    invoke-direct {p0, v0, p1, p2}, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->showRcsNotification(ILjava/lang/String;Ljava/lang/String;)V

    .line 394
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mContext:Landroid/content/Context;

    .line 395
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 394
    const/4 v2, 0x0

    const-string/jumbo v3, "user_setup_complete"

    invoke-static {v0, v3, v2}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v1, :cond_1

    move v0, v1

    goto :goto_0

    :cond_1
    move v0, v2

    .line 396
    .local v0, "isSetupWizardCompleted":Z
    :goto_0
    iget-boolean v3, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mTcPopupFlag:Z

    if-nez v3, :cond_2

    if-eqz v0, :cond_2

    .line 397
    invoke-virtual {p0, v2}, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->sendEmptyMessage(I)Z

    .line 400
    :cond_2
    sget-object v3, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v4, "wait yes or no"

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 401
    invoke-direct {p0, p4}, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->shallRcsRegisterByDefault(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 402
    iput-boolean v1, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mAcceptReject:Z

    goto :goto_1

    .line 405
    :cond_3
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mSemaphore:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v1}, Ljava/util/concurrent/Semaphore;->acquire()V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 408
    goto :goto_1

    .line 406
    :catch_0
    move-exception v1

    .line 407
    .local v1, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 410
    .end local v1    # "e":Ljava/lang/InterruptedException;
    :goto_1
    sget-object v1, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "receive yes or no:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v4, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mAcceptReject:Z

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 411
    iput-boolean v2, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mTcPopupFlag:Z

    .line 412
    iget-boolean v1, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mAcceptReject:Z

    return v1

    .line 388
    .end local v0    # "isSetupWizardCompleted":Z
    :cond_4
    :goto_2
    sget-object v0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "popup dialog cancelled mTitle :"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mTitle:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "mMessage : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mMessage:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "mAccept : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mAccept:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "mReject :"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mReject:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 390
    return v1
.end method

.method public getAcceptReject(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Z
    .locals 6
    .param p1, "title"    # Ljava/lang/String;
    .param p2, "message"    # Ljava/lang/String;
    .param p3, "accept"    # Ljava/lang/String;
    .param p4, "reject"    # Ljava/lang/String;
    .param p5, "phoneId"    # I

    .line 418
    iput-object p1, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mTitle:Ljava/lang/String;

    .line 419
    iput-object p2, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mMessage:Ljava/lang/String;

    .line 420
    iput-object p3, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mAccept:Ljava/lang/String;

    .line 421
    iput-object p4, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mReject:Ljava/lang/String;

    .line 422
    iput p5, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mPhoneId:I

    .line 424
    sget-object v0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "phoneId : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 426
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mContext:Landroid/content/Context;

    iget v1, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mPhoneId:I

    .line 427
    const/4 v2, 0x1

    const-string/jumbo v3, "support_notification_for_TnC"

    invoke-static {v0, v1, v3, v2}, Lcom/sec/internal/ims/config/GlobalSettingsInternal;->getBoolean(Landroid/content/Context;ILjava/lang/String;Z)Z

    move-result v0

    .line 429
    .local v0, "supportNotiBar":Z
    iget-object v1, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mTitle:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->isStringValid(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    iget-object v1, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mMessage:Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->isStringValid(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    iget-object v1, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mAccept:Ljava/lang/String;

    .line 430
    invoke-static {v1}, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->shouldShowButton(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mReject:Ljava/lang/String;

    invoke-static {v1}, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->shouldShowButton(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_2

    .line 436
    :cond_0
    const v1, 0xa807ad

    invoke-direct {p0, v1, p1, p2}, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->showRcsNotification(ILjava/lang/String;Ljava/lang/String;)V

    .line 437
    iget-object v1, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mContext:Landroid/content/Context;

    .line 438
    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 437
    const/4 v3, 0x0

    const-string/jumbo v4, "user_setup_complete"

    invoke-static {v1, v4, v3}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    if-ne v1, v2, :cond_1

    move v1, v2

    goto :goto_0

    :cond_1
    move v1, v3

    .line 439
    .local v1, "isSetupWizardCompleted":Z
    :goto_0
    iget-boolean v4, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mTcPopupFlag:Z

    if-nez v4, :cond_2

    if-eqz v1, :cond_2

    .line 440
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {p0, v3, v4}, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->sendMessage(Landroid/os/Message;)Z

    .line 443
    :cond_2
    sget-object v4, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v5, "wait yes or no"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 444
    invoke-direct {p0, p4}, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->shallRcsRegisterByDefault(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 445
    iput-boolean v2, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mAcceptReject:Z

    goto :goto_1

    .line 448
    :cond_3
    :try_start_0
    iget-object v2, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mSemaphore:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v2}, Ljava/util/concurrent/Semaphore;->acquire()V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 451
    goto :goto_1

    .line 449
    :catch_0
    move-exception v2

    .line 450
    .local v2, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v2}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 453
    .end local v2    # "e":Ljava/lang/InterruptedException;
    :goto_1
    sget-object v2, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "receive yes or no:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v5, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mAcceptReject:Z

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 454
    iput-boolean v3, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mTcPopupFlag:Z

    .line 455
    iget-boolean v2, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mAcceptReject:Z

    return v2

    .line 431
    .end local v1    # "isSetupWizardCompleted":Z
    :cond_4
    :goto_2
    sget-object v1, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "popup dialog cancelled mTitle :"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mTitle:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "mMessage : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mMessage:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "mAccept : "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mAccept:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "mReject :"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mReject:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 433
    return v2
.end method

.method public getMsisdn(Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .param p1, "countryCode"    # Ljava/lang/String;

    .line 485
    iput-object p1, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mCountryCode:Ljava/lang/String;

    .line 487
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mContext:Landroid/content/Context;

    .line 488
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 487
    const/4 v1, 0x0

    const-string/jumbo v2, "user_setup_complete"

    invoke-static {v0, v2, v1}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    move v1, v2

    :cond_0
    move v0, v1

    .line 489
    .local v0, "isSetupWizardCompleted":Z
    if-eqz v0, :cond_1

    .line 490
    const/4 v1, 0x2

    invoke-virtual {p0, v1}, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->sendEmptyMessage(I)Z

    goto :goto_0

    .line 492
    :cond_1
    const v1, 0x3636a01

    const/4 v3, 0x0

    invoke-direct {p0, v1, v3, v3}, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->showRcsNotification(ILjava/lang/String;Ljava/lang/String;)V

    .line 495
    :goto_0
    sget-object v1, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v3, "wait MSISDN"

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 497
    :try_start_0
    iget-object v1, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mSemaphore:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v1}, Ljava/util/concurrent/Semaphore;->acquire()V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 500
    goto :goto_1

    .line 498
    :catch_0
    move-exception v1

    .line 499
    .local v1, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v1}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 501
    .end local v1    # "e":Ljava/lang/InterruptedException;
    :goto_1
    iget-boolean v1, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mYesNo:Z

    if-ne v1, v2, :cond_2

    .line 502
    sget-object v1, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "receive MSISDN:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mMsisdn:Ljava/lang/String;

    invoke-static {v3}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    .line 503
    :cond_2
    iget-boolean v1, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mSkip:Z

    if-ne v1, v2, :cond_3

    .line 504
    sget-object v1, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v2, "skip MSISDN"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 505
    const-string/jumbo v1, "skip"

    iput-object v1, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mMsisdn:Ljava/lang/String;

    goto :goto_2

    .line 507
    :cond_3
    sget-object v1, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->LOG_TAG:Ljava/lang/String;

    const-string v2, "no"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 509
    :goto_2
    iget-object v1, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mMsisdn:Ljava/lang/String;

    return-object v1
.end method

.method public getMsisdn(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3
    .param p1, "countryCode"    # Ljava/lang/String;
    .param p2, "oldMsisdn"    # Ljava/lang/String;

    .line 478
    iput-object p2, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mMsisdn:Ljava/lang/String;

    .line 479
    sget-object v0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Setting old msisdn: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " entered earlier by user"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 480
    invoke-virtual {p0, p1}, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->getMsisdn(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getNextCancel()Z
    .locals 2

    .line 521
    const/4 v0, 0x5

    invoke-virtual {p0, v0}, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->sendEmptyMessage(I)Z

    .line 523
    sget-object v0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "wait Next or Cancel"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 525
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mSemaphore:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v0}, Ljava/util/concurrent/Semaphore;->acquire()V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 528
    goto :goto_0

    .line 526
    :catch_0
    move-exception v0

    .line 527
    .local v0, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 529
    .end local v0    # "e":Ljava/lang/InterruptedException;
    :goto_0
    iget-boolean v0, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mNextCancel:Z

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 530
    sget-object v0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getNextCancel : next"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 532
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->LOG_TAG:Ljava/lang/String;

    const-string v1, "getNextCancel : cancel"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 533
    :goto_1
    iget-boolean v0, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mNextCancel:Z

    return v0
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 10
    .param p1, "msg"    # Landroid/os/Message;

    .line 265
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    .line 267
    sget-object v0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "message:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 268
    iget v0, p1, Landroid/os/Message;->what:I

    const v1, 0x10100

    const/4 v2, 0x0

    const/16 v3, 0x7f6

    packed-switch v0, :pswitch_data_0

    .line 367
    sget-object v0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->LOG_TAG:Ljava/lang/String;

    const-string/jumbo v1, "unknown message!!"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_2

    .line 357
    :pswitch_0
    sget-object v0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->LOG_TAG:Ljava/lang/String;

    const-string v1, "HANDLE_SIM_REFRESH"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 358
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/app/AlertDialog;

    .line 359
    .local v0, "dialog2":Landroid/app/AlertDialog;
    if-eqz v0, :cond_3

    .line 360
    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    .line 361
    iget-object v1, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mSemaphore:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v1}, Ljava/util/concurrent/Semaphore;->release()V

    .line 362
    sget-object v1, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->LOG_TAG:Ljava/lang/String;

    const-string v2, "dismiss Dialog for getMsisdn"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_2

    .line 333
    .end local v0    # "dialog2":Landroid/app/AlertDialog;
    :pswitch_1
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mContext:Landroid/content/Context;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->createAutoconfigBuilder(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mDialog:Landroid/app/AlertDialog;

    .line 334
    const-string/jumbo v0, "ro.build.scafe.cream"

    invoke-static {v0}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v4, "white"

    invoke-virtual {v0, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 335
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/view/Window;->setType(I)V

    goto :goto_0

    .line 338
    :cond_0
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 340
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/view/Window;->setType(I)V

    .line 343
    :goto_0
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog;->setCancelable(Z)V

    .line 344
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    .line 345
    goto/16 :goto_2

    .line 348
    :pswitch_2
    sget-object v0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->LOG_TAG:Ljava/lang/String;

    const-string v1, "GetOTP - Timeout"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 349
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/app/AlertDialog;

    .line 350
    .local v0, "dialog":Landroid/app/AlertDialog;
    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    .line 353
    iget-object v1, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mSemaphore:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v1}, Ljava/util/concurrent/Semaphore;->release()V

    .line 354
    goto/16 :goto_2

    .line 321
    .end local v0    # "dialog":Landroid/app/AlertDialog;
    :pswitch_3
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mContext:Landroid/content/Context;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->createApiBuilder(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mDialog:Landroid/app/AlertDialog;

    .line 322
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 325
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/view/Window;->setType(I)V

    .line 326
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog;->setCancelable(Z)V

    .line 327
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    .line 328
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mDialog:Landroid/app/AlertDialog;

    const v1, 0x102000b

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 329
    .local v0, "textView1":Landroid/widget/TextView;
    const/high16 v1, 0x41600000    # 14.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 330
    goto/16 :goto_2

    .line 304
    .end local v0    # "textView1":Landroid/widget/TextView;
    :pswitch_4
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mContext:Landroid/content/Context;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->createMsisdnBuilder(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mDialog:Landroid/app/AlertDialog;

    .line 305
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x20

    invoke-virtual {v0, v1}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 307
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x7d5

    invoke-virtual {v0, v1}, Landroid/view/Window;->setType(I)V

    .line 308
    const-string/jumbo v0, "ro.build.scafe.version"

    invoke-static {v0}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "2017A"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 309
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/view/Window;->setType(I)V

    goto :goto_1

    .line 311
    :cond_1
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/high16 v1, 0x10000

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 312
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/view/Window;->setType(I)V

    .line 315
    :goto_1
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog;->setCancelable(Z)V

    .line 316
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    .line 317
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mDialog:Landroid/app/AlertDialog;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setEnabled(Z)V

    .line 318
    goto/16 :goto_2

    .line 293
    :pswitch_5
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mContext:Landroid/content/Context;

    invoke-direct {p0, v0}, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->createOtpBuilder(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mDialog:Landroid/app/AlertDialog;

    .line 294
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/view/Window;->setType(I)V

    .line 295
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 298
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog;->setCancelable(Z)V

    .line 299
    const/4 v0, 0x4

    iget-object v1, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mDialog:Landroid/app/AlertDialog;

    invoke-virtual {p0, v0, v1}, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    const-wide/32 v1, 0x493e0

    invoke-virtual {p0, v0, v1, v2}, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 300
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    .line 301
    goto :goto_2

    .line 270
    :pswitch_6
    sget-object v0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->LOG_TAG:Ljava/lang/String;

    const-string v2, "accept, reject dialog create & show"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 271
    iget-object v5, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mContext:Landroid/content/Context;

    iget-object v6, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mTitle:Ljava/lang/String;

    iget-object v7, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mMessage:Ljava/lang/String;

    iget-object v8, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mAccept:Ljava/lang/String;

    iget-object v9, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mReject:Ljava/lang/String;

    move-object v4, p0

    invoke-direct/range {v4 .. v9}, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->createAcceptRejectBuilder(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 272
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mDialog:Landroid/app/AlertDialog;

    .line 273
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 276
    iget-object v0, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/view/Window;->setType(I)V

    .line 278
    const/4 v0, 0x1

    .line 280
    .local v0, "supportNotiBar":Z
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-eqz v1, :cond_2

    .line 281
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    .line 282
    sget-object v1, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "support_notification_for_TnC : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 285
    :cond_2
    sget-object v1, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "supportNotiBar : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 287
    iget-object v1, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mDialog:Landroid/app/AlertDialog;

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog;->setCancelable(Z)V

    .line 288
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mTcPopupFlag:Z

    .line 289
    iget-object v1, p0, Lcom/sec/internal/ims/config/adapters/DialogAdapter;->mDialog:Landroid/app/AlertDialog;

    invoke-virtual {v1}, Landroid/app/AlertDialog;->show()V

    .line 290
    nop

    .line 369
    .end local v0    # "supportNotiBar":Z
    :cond_3
    :goto_2
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
