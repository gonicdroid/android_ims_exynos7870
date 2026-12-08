.class final enum Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor$VoltePreferenceChangedReason;
.super Ljava/lang/Enum;
.source "RegistrationGovernorKor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "VoltePreferenceChangedReason"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor$VoltePreferenceChangedReason;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor$VoltePreferenceChangedReason;

.field public static final enum LTE_MODE:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor$VoltePreferenceChangedReason;

.field public static final enum VOLTE_SETTING:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor$VoltePreferenceChangedReason;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 141
    new-instance v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor$VoltePreferenceChangedReason;

    const/4 v1, 0x0

    const-string v2, "VOLTE_SETTING"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor$VoltePreferenceChangedReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor$VoltePreferenceChangedReason;->VOLTE_SETTING:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor$VoltePreferenceChangedReason;

    .line 142
    new-instance v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor$VoltePreferenceChangedReason;

    const/4 v2, 0x1

    const-string v3, "LTE_MODE"

    invoke-direct {v0, v3, v2}, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor$VoltePreferenceChangedReason;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor$VoltePreferenceChangedReason;->LTE_MODE:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor$VoltePreferenceChangedReason;

    .line 139
    const/4 v0, 0x2

    new-array v0, v0, [Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor$VoltePreferenceChangedReason;

    sget-object v3, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor$VoltePreferenceChangedReason;->VOLTE_SETTING:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor$VoltePreferenceChangedReason;

    aput-object v3, v0, v1

    sget-object v1, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor$VoltePreferenceChangedReason;->LTE_MODE:Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor$VoltePreferenceChangedReason;

    aput-object v1, v0, v2

    sput-object v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor$VoltePreferenceChangedReason;->$VALUES:[Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor$VoltePreferenceChangedReason;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 139
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor$VoltePreferenceChangedReason;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 139
    const-class v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor$VoltePreferenceChangedReason;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor$VoltePreferenceChangedReason;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor$VoltePreferenceChangedReason;
    .locals 1

    .line 139
    sget-object v0, Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor$VoltePreferenceChangedReason;->$VALUES:[Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor$VoltePreferenceChangedReason;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor$VoltePreferenceChangedReason;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/imsservice/governor/RegistrationGovernorKor$VoltePreferenceChangedReason;

    return-object v0
.end method
