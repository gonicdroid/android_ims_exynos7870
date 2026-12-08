.class public final enum Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$ThrottleState;
.super Ljava/lang/Enum;
.source "RegistrationGovernor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ThrottleState"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$ThrottleState;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$ThrottleState;

.field public static final enum IDLE:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$ThrottleState;

.field public static final enum PERMANENTLY_STOPPED:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$ThrottleState;

.field public static final enum TEMPORARY_THROTTLED:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$ThrottleState;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 84
    new-instance v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$ThrottleState;

    const/4 v1, 0x0

    const-string v2, "IDLE"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$ThrottleState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$ThrottleState;->IDLE:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$ThrottleState;

    new-instance v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$ThrottleState;

    const/4 v2, 0x1

    const-string v3, "TEMPORARY_THROTTLED"

    invoke-direct {v0, v3, v2}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$ThrottleState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$ThrottleState;->TEMPORARY_THROTTLED:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$ThrottleState;

    new-instance v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$ThrottleState;

    const/4 v3, 0x2

    const-string v4, "PERMANENTLY_STOPPED"

    invoke-direct {v0, v4, v3}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$ThrottleState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$ThrottleState;->PERMANENTLY_STOPPED:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$ThrottleState;

    .line 83
    const/4 v0, 0x3

    new-array v0, v0, [Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$ThrottleState;

    sget-object v4, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$ThrottleState;->IDLE:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$ThrottleState;

    aput-object v4, v0, v1

    sget-object v1, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$ThrottleState;->TEMPORARY_THROTTLED:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$ThrottleState;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$ThrottleState;->PERMANENTLY_STOPPED:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$ThrottleState;

    aput-object v1, v0, v3

    sput-object v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$ThrottleState;->$VALUES:[Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$ThrottleState;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 83
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$ThrottleState;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 83
    const-class v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$ThrottleState;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$ThrottleState;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$ThrottleState;
    .locals 1

    .line 83
    sget-object v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$ThrottleState;->$VALUES:[Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$ThrottleState;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$ThrottleState;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernor$ThrottleState;

    return-object v0
.end method
