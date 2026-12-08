.class public final enum Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$OmadmConfigState;
.super Ljava/lang/Enum;
.source "RegistrationManagerBase.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/imsservice/RegistrationManagerBase;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401c
    name = "OmadmConfigState"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$OmadmConfigState;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$OmadmConfigState;

.field public static final enum FINISHED:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$OmadmConfigState;

.field public static final enum IDLE:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$OmadmConfigState;

.field public static final enum TRIGGERED:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$OmadmConfigState;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 308
    new-instance v0, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$OmadmConfigState;

    const/4 v1, 0x0

    const-string v2, "IDLE"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$OmadmConfigState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$OmadmConfigState;->IDLE:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$OmadmConfigState;

    new-instance v0, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$OmadmConfigState;

    const/4 v2, 0x1

    const-string v3, "TRIGGERED"

    invoke-direct {v0, v3, v2}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$OmadmConfigState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$OmadmConfigState;->TRIGGERED:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$OmadmConfigState;

    new-instance v0, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$OmadmConfigState;

    const/4 v3, 0x2

    const-string v4, "FINISHED"

    invoke-direct {v0, v4, v3}, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$OmadmConfigState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$OmadmConfigState;->FINISHED:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$OmadmConfigState;

    .line 307
    const/4 v0, 0x3

    new-array v0, v0, [Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$OmadmConfigState;

    sget-object v4, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$OmadmConfigState;->IDLE:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$OmadmConfigState;

    aput-object v4, v0, v1

    sget-object v1, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$OmadmConfigState;->TRIGGERED:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$OmadmConfigState;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$OmadmConfigState;->FINISHED:Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$OmadmConfigState;

    aput-object v1, v0, v3

    sput-object v0, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$OmadmConfigState;->$VALUES:[Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$OmadmConfigState;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 307
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$OmadmConfigState;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 307
    const-class v0, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$OmadmConfigState;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$OmadmConfigState;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$OmadmConfigState;
    .locals 1

    .line 307
    sget-object v0, Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$OmadmConfigState;->$VALUES:[Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$OmadmConfigState;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$OmadmConfigState;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/imsservice/RegistrationManagerBase$OmadmConfigState;

    return-object v0
.end method
