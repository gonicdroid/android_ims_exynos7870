.class final enum Lcom/sec/internal/ims/imsservice/SettingsProviderUtility$DB_CREAT_STATE;
.super Ljava/lang/Enum;
.source "SettingsProviderUtility.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/imsservice/SettingsProviderUtility;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "DB_CREAT_STATE"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/imsservice/SettingsProviderUtility$DB_CREAT_STATE;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/imsservice/SettingsProviderUtility$DB_CREAT_STATE;

.field public static final enum DB_CREATED:Lcom/sec/internal/ims/imsservice/SettingsProviderUtility$DB_CREAT_STATE;

.field public static final enum DB_CREATING_FAIL:Lcom/sec/internal/ims/imsservice/SettingsProviderUtility$DB_CREAT_STATE;

.field public static final enum DB_NEVER_CREATED:Lcom/sec/internal/ims/imsservice/SettingsProviderUtility$DB_CREAT_STATE;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 13
    new-instance v0, Lcom/sec/internal/ims/imsservice/SettingsProviderUtility$DB_CREAT_STATE;

    const/4 v1, 0x0

    const-string v2, "DB_NEVER_CREATED"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/imsservice/SettingsProviderUtility$DB_CREAT_STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/SettingsProviderUtility$DB_CREAT_STATE;->DB_NEVER_CREATED:Lcom/sec/internal/ims/imsservice/SettingsProviderUtility$DB_CREAT_STATE;

    new-instance v0, Lcom/sec/internal/ims/imsservice/SettingsProviderUtility$DB_CREAT_STATE;

    const/4 v2, 0x1

    const-string v3, "DB_CREATING_FAIL"

    invoke-direct {v0, v3, v2}, Lcom/sec/internal/ims/imsservice/SettingsProviderUtility$DB_CREAT_STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/SettingsProviderUtility$DB_CREAT_STATE;->DB_CREATING_FAIL:Lcom/sec/internal/ims/imsservice/SettingsProviderUtility$DB_CREAT_STATE;

    new-instance v0, Lcom/sec/internal/ims/imsservice/SettingsProviderUtility$DB_CREAT_STATE;

    const/4 v3, 0x2

    const-string v4, "DB_CREATED"

    invoke-direct {v0, v4, v3}, Lcom/sec/internal/ims/imsservice/SettingsProviderUtility$DB_CREAT_STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/imsservice/SettingsProviderUtility$DB_CREAT_STATE;->DB_CREATED:Lcom/sec/internal/ims/imsservice/SettingsProviderUtility$DB_CREAT_STATE;

    .line 12
    const/4 v0, 0x3

    new-array v0, v0, [Lcom/sec/internal/ims/imsservice/SettingsProviderUtility$DB_CREAT_STATE;

    sget-object v4, Lcom/sec/internal/ims/imsservice/SettingsProviderUtility$DB_CREAT_STATE;->DB_NEVER_CREATED:Lcom/sec/internal/ims/imsservice/SettingsProviderUtility$DB_CREAT_STATE;

    aput-object v4, v0, v1

    sget-object v1, Lcom/sec/internal/ims/imsservice/SettingsProviderUtility$DB_CREAT_STATE;->DB_CREATING_FAIL:Lcom/sec/internal/ims/imsservice/SettingsProviderUtility$DB_CREAT_STATE;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/imsservice/SettingsProviderUtility$DB_CREAT_STATE;->DB_CREATED:Lcom/sec/internal/ims/imsservice/SettingsProviderUtility$DB_CREAT_STATE;

    aput-object v1, v0, v3

    sput-object v0, Lcom/sec/internal/ims/imsservice/SettingsProviderUtility$DB_CREAT_STATE;->$VALUES:[Lcom/sec/internal/ims/imsservice/SettingsProviderUtility$DB_CREAT_STATE;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 12
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/imsservice/SettingsProviderUtility$DB_CREAT_STATE;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 12
    const-class v0, Lcom/sec/internal/ims/imsservice/SettingsProviderUtility$DB_CREAT_STATE;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/imsservice/SettingsProviderUtility$DB_CREAT_STATE;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/imsservice/SettingsProviderUtility$DB_CREAT_STATE;
    .locals 1

    .line 12
    sget-object v0, Lcom/sec/internal/ims/imsservice/SettingsProviderUtility$DB_CREAT_STATE;->$VALUES:[Lcom/sec/internal/ims/imsservice/SettingsProviderUtility$DB_CREAT_STATE;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/imsservice/SettingsProviderUtility$DB_CREAT_STATE;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/imsservice/SettingsProviderUtility$DB_CREAT_STATE;

    return-object v0
.end method
