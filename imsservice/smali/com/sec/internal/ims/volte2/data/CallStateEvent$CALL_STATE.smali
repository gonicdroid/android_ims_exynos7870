.class public final enum Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;
.super Ljava/lang/Enum;
.source "CallStateEvent.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/sec/internal/ims/volte2/data/CallStateEvent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "CALL_STATE"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

.field public static final enum CALLING:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

.field public static final enum CONFERENCE_ADDED:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

.field public static final enum CONFERENCE_PARTICIPANTS_UPDATED:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

.field public static final enum CONFERENCE_REMOVED:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

.field public static final enum EARLY_MEDIA_START:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

.field public static final enum ENDED:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

.field public static final enum ERROR:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

.field public static final enum ESTABLISHED:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

.field public static final enum EXTEND_TO_CONFERENCE:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

.field public static final enum FORWARDED:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

.field public static final enum HELD_BOTH:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

.field public static final enum HELD_LOCAL:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

.field public static final enum HELD_REMOTE:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

.field public static final enum MODIFIED:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

.field public static final enum MODIFY_REQUESTED:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

.field public static final enum NOT_INITIALIZED:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

.field public static final enum REFRESHFAIL:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

.field public static final enum RINGING_BACK:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

.field public static final enum SESSIONPROGRESS:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

.field public static final enum TRYING:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;


# direct methods
.method static constructor <clinit>()V
    .locals 16

    .line 71
    new-instance v0, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    const/4 v1, 0x0

    const-string v2, "NOT_INITIALIZED"

    invoke-direct {v0, v2, v1}, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->NOT_INITIALIZED:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    .line 72
    new-instance v0, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    const/4 v2, 0x1

    const-string v3, "CALLING"

    invoke-direct {v0, v3, v2}, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->CALLING:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    .line 73
    new-instance v0, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    const/4 v3, 0x2

    const-string v4, "TRYING"

    invoke-direct {v0, v4, v3}, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->TRYING:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    .line 74
    new-instance v0, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    const/4 v4, 0x3

    const-string v5, "EARLY_MEDIA_START"

    invoke-direct {v0, v5, v4}, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->EARLY_MEDIA_START:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    .line 75
    new-instance v0, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    const/4 v5, 0x4

    const-string v6, "SESSIONPROGRESS"

    invoke-direct {v0, v6, v5}, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->SESSIONPROGRESS:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    .line 76
    new-instance v0, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    const/4 v6, 0x5

    const-string v7, "RINGING_BACK"

    invoke-direct {v0, v7, v6}, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->RINGING_BACK:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    .line 77
    new-instance v0, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    const/4 v7, 0x6

    const-string v8, "FORWARDED"

    invoke-direct {v0, v8, v7}, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->FORWARDED:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    .line 78
    new-instance v0, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    const/4 v8, 0x7

    const-string v9, "ESTABLISHED"

    invoke-direct {v0, v9, v8}, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->ESTABLISHED:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    .line 79
    new-instance v0, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    const/16 v9, 0x8

    const-string v10, "REFRESHFAIL"

    invoke-direct {v0, v10, v9}, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->REFRESHFAIL:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    .line 80
    new-instance v0, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    const/16 v10, 0x9

    const-string v11, "ENDED"

    invoke-direct {v0, v11, v10}, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->ENDED:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    .line 81
    new-instance v0, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    const/16 v11, 0xa

    const-string v12, "HELD_LOCAL"

    invoke-direct {v0, v12, v11}, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->HELD_LOCAL:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    .line 82
    new-instance v0, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    const/16 v12, 0xb

    const-string v13, "HELD_REMOTE"

    invoke-direct {v0, v13, v12}, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->HELD_REMOTE:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    .line 83
    new-instance v0, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    const/16 v13, 0xc

    const-string v14, "HELD_BOTH"

    invoke-direct {v0, v14, v13}, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->HELD_BOTH:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    .line 84
    new-instance v0, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    const/16 v14, 0xd

    const-string v15, "MODIFY_REQUESTED"

    invoke-direct {v0, v15, v14}, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->MODIFY_REQUESTED:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    .line 85
    new-instance v0, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    const/16 v15, 0xe

    const-string v14, "MODIFIED"

    invoke-direct {v0, v14, v15}, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->MODIFIED:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    .line 86
    new-instance v0, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    const-string v14, "CONFERENCE_ADDED"

    const/16 v15, 0xf

    invoke-direct {v0, v14, v15}, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->CONFERENCE_ADDED:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    .line 87
    new-instance v0, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    const-string v14, "CONFERENCE_REMOVED"

    const/16 v15, 0x10

    invoke-direct {v0, v14, v15}, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->CONFERENCE_REMOVED:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    .line 88
    new-instance v0, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    const-string v14, "CONFERENCE_PARTICIPANTS_UPDATED"

    const/16 v15, 0x11

    invoke-direct {v0, v14, v15}, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->CONFERENCE_PARTICIPANTS_UPDATED:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    .line 89
    new-instance v0, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    const-string v14, "EXTEND_TO_CONFERENCE"

    const/16 v15, 0x12

    invoke-direct {v0, v14, v15}, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->EXTEND_TO_CONFERENCE:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    .line 90
    new-instance v0, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    const-string v14, "ERROR"

    const/16 v15, 0x13

    invoke-direct {v0, v14, v15}, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->ERROR:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    .line 70
    const/16 v0, 0x14

    new-array v0, v0, [Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    sget-object v14, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->NOT_INITIALIZED:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    aput-object v14, v0, v1

    sget-object v1, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->CALLING:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->TRYING:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    aput-object v1, v0, v3

    sget-object v1, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->EARLY_MEDIA_START:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    aput-object v1, v0, v4

    sget-object v1, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->SESSIONPROGRESS:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    aput-object v1, v0, v5

    sget-object v1, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->RINGING_BACK:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    aput-object v1, v0, v6

    sget-object v1, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->FORWARDED:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    aput-object v1, v0, v7

    sget-object v1, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->ESTABLISHED:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    aput-object v1, v0, v8

    sget-object v1, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->REFRESHFAIL:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    aput-object v1, v0, v9

    sget-object v1, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->ENDED:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    aput-object v1, v0, v10

    sget-object v1, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->HELD_LOCAL:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    aput-object v1, v0, v11

    sget-object v1, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->HELD_REMOTE:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    aput-object v1, v0, v12

    sget-object v1, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->HELD_BOTH:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    aput-object v1, v0, v13

    sget-object v1, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->MODIFY_REQUESTED:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    const/16 v2, 0xd

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->MODIFIED:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    const/16 v2, 0xe

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->CONFERENCE_ADDED:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    const/16 v2, 0xf

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->CONFERENCE_REMOVED:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    const/16 v2, 0x10

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->CONFERENCE_PARTICIPANTS_UPDATED:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    const/16 v2, 0x11

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->EXTEND_TO_CONFERENCE:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    const/16 v2, 0x12

    aput-object v1, v0, v2

    sget-object v1, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->ERROR:Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    const/16 v2, 0x13

    aput-object v1, v0, v2

    sput-object v0, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->$VALUES:[Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 70
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;
    .locals 1
    .param p0, "name"    # Ljava/lang/String;

    .line 70
    const-class v0, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    return-object v0
.end method

.method public static values()[Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;
    .locals 1

    .line 70
    sget-object v0, Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->$VALUES:[Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    invoke-virtual {v0}, [Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/sec/internal/ims/volte2/data/CallStateEvent$CALL_STATE;

    return-object v0
.end method
