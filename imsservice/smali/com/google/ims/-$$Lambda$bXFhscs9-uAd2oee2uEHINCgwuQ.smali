.class public final synthetic Lcom/google/ims/-$$Lambda$bXFhscs9-uAd2oee2uEHINCgwuQ;
.super Ljava/lang/Object;
.source "lambda"

# interfaces
.implements Lcom/google/ims/SecCompatImsService$SecMMTelFeature$ListenerCallback;


# static fields
.field public static final synthetic INSTANCE:Lcom/google/ims/-$$Lambda$bXFhscs9-uAd2oee2uEHINCgwuQ;


# direct methods
.method static synthetic constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/google/ims/-$$Lambda$bXFhscs9-uAd2oee2uEHINCgwuQ;

    invoke-direct {v0}, Lcom/google/ims/-$$Lambda$bXFhscs9-uAd2oee2uEHINCgwuQ;-><init>()V

    sput-object v0, Lcom/google/ims/-$$Lambda$bXFhscs9-uAd2oee2uEHINCgwuQ;->INSTANCE:Lcom/google/ims/-$$Lambda$bXFhscs9-uAd2oee2uEHINCgwuQ;

    return-void
.end method

.method private synthetic constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final call(Lcom/android/ims/internal/IImsRegistrationListener;)V
    .registers 2

    invoke-interface {p1}, Lcom/android/ims/internal/IImsRegistrationListener;->registrationResumed()V

    return-void
.end method
