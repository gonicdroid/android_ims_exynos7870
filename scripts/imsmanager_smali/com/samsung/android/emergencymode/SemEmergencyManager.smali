.class public Lcom/samsung/android/emergencymode/SemEmergencyManager;
.super Ljava/lang/Object;
.source "SemEmergencyManager.java"

.field private static final sInstance:Lcom/samsung/android/emergencymode/SemEmergencyManager;

.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/samsung/android/emergencymode/SemEmergencyManager;

    invoke-direct {v0}, Lcom/samsung/android/emergencymode/SemEmergencyManager;-><init>()V

    sput-object v0, Lcom/samsung/android/emergencymode/SemEmergencyManager;->sInstance:Lcom/samsung/android/emergencymode/SemEmergencyManager;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/samsung/android/emergencymode/SemEmergencyManager;
    .locals 1

    sget-object v0, Lcom/samsung/android/emergencymode/SemEmergencyManager;->sInstance:Lcom/samsung/android/emergencymode/SemEmergencyManager;

    return-object v0
.end method

.method public static isEmergencyMode(Landroid/content/Context;)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public checkModeType(I)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method
