.class public Lcom/sec/internal/ims/volte2/util/DialogXmlParser;
.super Ljava/lang/Object;
.source "DialogXmlParser.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String;

.field private static final MDEC_TYPE_NONE:I = 0x0

.field private static final MDEC_TYPE_PRIMARY:I = 0x1

.field private static final MDEC_TYPE_SECONDARY:I = 0x2

.field private static sInstance:Lcom/sec/internal/ims/volte2/util/DialogXmlParser;


# instance fields
.field private mXPath:Ljavax/xml/xpath/XPath;

.field private mXPathCallId:Ljavax/xml/xpath/XPathExpression;

.field private mXPathCode:Ljavax/xml/xpath/XPathExpression;

.field private mXPathDialog:Ljavax/xml/xpath/XPathExpression;

.field private mXPathDialogInfo:Ljavax/xml/xpath/XPathExpression;

.field private mXPathDirection:Ljavax/xml/xpath/XPathExpression;

.field private mXPathEntity:Ljavax/xml/xpath/XPathExpression;

.field private mXPathEvent:Ljavax/xml/xpath/XPathExpression;

.field private mXPathExclusive:Ljavax/xml/xpath/XPathExpression;

.field private mXPathId:Ljavax/xml/xpath/XPathExpression;

.field private mXPathLocalDisplay:Ljavax/xml/xpath/XPathExpression;

.field private mXPathLocalDisplayName:Ljavax/xml/xpath/XPathExpression;

.field private mXPathLocalIdentity:Ljavax/xml/xpath/XPathExpression;

.field private mXPathLocalTag:Ljavax/xml/xpath/XPathExpression;

.field private mXPathLocalTarget:Ljavax/xml/xpath/XPathExpression;

.field private mXPathLocalUri:Ljavax/xml/xpath/XPathExpression;

.field private mXPathMediaAttributes:Ljavax/xml/xpath/XPathExpression;

.field private mXPathMediaDirection:Ljavax/xml/xpath/XPathExpression;

.field private mXPathMediaPortZero:Ljavax/xml/xpath/XPathExpression;

.field private mXPathMediaType:Ljavax/xml/xpath/XPathExpression;

.field private mXPathRemoteDisplay:Ljavax/xml/xpath/XPathExpression;

.field private mXPathRemoteDisplayName:Ljavax/xml/xpath/XPathExpression;

.field private mXPathRemoteIdentity:Ljavax/xml/xpath/XPathExpression;

.field private mXPathRemoteTag:Ljavax/xml/xpath/XPathExpression;

.field private mXPathSessionDesc:Ljavax/xml/xpath/XPathExpression;

.field private mXPathSipInstance:Ljavax/xml/xpath/XPathExpression;

.field private mXPathSipRendering:Ljavax/xml/xpath/XPathExpression;

.field private mXPathState:Ljavax/xml/xpath/XPathExpression;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 33
    const-class v0, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->LOG_TAG:Ljava/lang/String;

    .line 34
    const/4 v0, 0x0

    sput-object v0, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->sInstance:Lcom/sec/internal/ims/volte2/util/DialogXmlParser;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 143
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 144
    invoke-direct {p0}, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->init()V

    .line 145
    return-void
.end method

.method private convertDialogCallState(Ljava/lang/String;)I
    .locals 2
    .param p1, "sipRendering"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    .line 231
    const-string v0, "no"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 232
    const/4 v0, 0x2

    return v0

    .line 235
    :cond_0
    return v1
.end method

.method private convertDialogCallType(Ljava/lang/String;)I
    .locals 2
    .param p1, "mediaType"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    .line 209
    const-string/jumbo v0, "video"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 210
    const/4 v0, 0x2

    return v0

    .line 213
    :cond_0
    return v1
.end method

.method private convertDialogDirection(Ljava/lang/String;)I
    .locals 4
    .param p1, "direction"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    .line 148
    const-string v0, "initiator"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 149
    return v1

    .line 150
    :cond_0
    const-string/jumbo v0, "recipient"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 151
    const/4 v0, 0x1

    return v0

    .line 153
    :cond_1
    new-instance v0, Ljava/text/ParseException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "invalid direction: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2, v1}, Ljava/text/ParseException;-><init>(Ljava/lang/String;I)V

    throw v0
.end method

.method private convertDialogMediaDirection(Ljava/lang/String;)I
    .locals 2
    .param p1, "mediaDirection"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    .line 217
    const-string/jumbo v0, "sendrecv"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 218
    const/4 v0, 0x4

    return v0

    .line 219
    :cond_0
    const-string/jumbo v0, "recvonly"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-ne v0, v1, :cond_1

    .line 220
    const/4 v0, 0x3

    return v0

    .line 221
    :cond_1
    const-string/jumbo v0, "sendonly"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-ne v0, v1, :cond_2

    .line 222
    const/4 v0, 0x2

    return v0

    .line 223
    :cond_2
    const-string v0, "inactive"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-ne v0, v1, :cond_3

    .line 224
    return v1

    .line 227
    :cond_3
    const/4 v0, 0x0

    return v0
.end method

.method private convertDialogState(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    .locals 7
    .param p1, "direction"    # I
    .param p2, "state"    # Ljava/lang/String;
    .param p3, "event"    # Ljava/lang/String;
    .param p4, "code"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    .line 159
    sget-object v0, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "convertDialogState(): "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " / "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 161
    invoke-static {p4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    invoke-static {p4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 162
    .local v0, "codeValue":I
    :goto_0
    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result v2

    const/4 v3, -0x1

    const/4 v4, 0x3

    const/4 v5, 0x2

    const/4 v6, 0x1

    sparse-switch v2, :sswitch_data_0

    :cond_1
    goto :goto_1

    :sswitch_0
    const-string v2, "early"

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    move v2, v6

    goto :goto_2

    :sswitch_1
    const-string v2, "confirmed"

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    move v2, v5

    goto :goto_2

    :sswitch_2
    const-string/jumbo v2, "trying"

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    move v2, v1

    goto :goto_2

    :sswitch_3
    const-string/jumbo v2, "terminated"

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    move v2, v4

    goto :goto_2

    :goto_1
    move v2, v3

    :goto_2
    if-eqz v2, :cond_6

    if-eq v2, v6, :cond_5

    if-eq v2, v5, :cond_4

    if-eq v2, v4, :cond_2

    goto :goto_3

    .line 179
    :cond_2
    const-string/jumbo v1, "rejected"

    invoke-virtual {v1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    const/16 v1, 0x1e6

    if-ne v0, v1, :cond_3

    .line 180
    return v4

    .line 182
    :cond_3
    return v5

    .line 177
    :cond_4
    return v6

    .line 171
    :cond_5
    if-ne p1, v6, :cond_7

    const/16 v2, 0xb4

    if-ne v0, v2, :cond_7

    .line 172
    return v1

    .line 166
    :cond_6
    if-nez p1, :cond_7

    .line 167
    const/4 v1, 0x4

    return v1

    .line 188
    :cond_7
    :goto_3
    sget-object v1, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->LOG_TAG:Ljava/lang/String;

    const-string v2, "convertDialogState(): ignoring"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 189
    return v3

    :sswitch_data_0
    .sparse-switch
        -0x4e02f1dd -> :sswitch_3
        -0x338ec7b9 -> :sswitch_2
        -0x2fedbca1 -> :sswitch_1
        0x5bd1763 -> :sswitch_0
    .end sparse-switch
.end method

.method private getDeviceIdFromSipInstanceId(Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .param p1, "sipInstanceId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/text/ParseException;
        }
    .end annotation

    .line 200
    const-string/jumbo v0, "urn:gsma:imei:([0-9-]+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 201
    .local v0, "m":Ljava/util/regex/Matcher;
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 202
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "[^0-9]"

    const-string v3, ""

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 205
    :cond_0
    new-instance v1, Ljava/text/ParseException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "invalid instance id: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3}, Ljava/text/ParseException;-><init>(Ljava/lang/String;I)V

    throw v1
.end method

.method public static getInstance()Lcom/sec/internal/ims/volte2/util/DialogXmlParser;
    .locals 1

    .line 37
    sget-object v0, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->sInstance:Lcom/sec/internal/ims/volte2/util/DialogXmlParser;

    if-nez v0, :cond_0

    .line 38
    new-instance v0, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;

    invoke-direct {v0}, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;-><init>()V

    sput-object v0, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->sInstance:Lcom/sec/internal/ims/volte2/util/DialogXmlParser;

    .line 41
    :cond_0
    sget-object v0, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->sInstance:Lcom/sec/internal/ims/volte2/util/DialogXmlParser;

    return-object v0
.end method

.method private init()V
    .locals 3

    .line 73
    invoke-static {}, Ljavax/xml/xpath/XPathFactory;->newInstance()Ljavax/xml/xpath/XPathFactory;

    move-result-object v0

    invoke-virtual {v0}, Ljavax/xml/xpath/XPathFactory;->newXPath()Ljavax/xml/xpath/XPath;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPath:Ljavax/xml/xpath/XPath;

    .line 74
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPath:Ljavax/xml/xpath/XPath;

    new-instance v1, Lcom/sec/internal/ims/volte2/util/DialogXmlParser$1;

    invoke-direct {v1, p0}, Lcom/sec/internal/ims/volte2/util/DialogXmlParser$1;-><init>(Lcom/sec/internal/ims/volte2/util/DialogXmlParser;)V

    invoke-interface {v0, v1}, Ljavax/xml/xpath/XPath;->setNamespaceContext(Ljavax/xml/namespace/NamespaceContext;)V

    .line 100
    :try_start_0
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPath:Ljavax/xml/xpath/XPath;

    const-string v1, "/dins:dialog-info"

    invoke-interface {v0, v1}, Ljavax/xml/xpath/XPath;->compile(Ljava/lang/String;)Ljavax/xml/xpath/XPathExpression;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPathDialogInfo:Ljavax/xml/xpath/XPathExpression;

    .line 101
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPath:Ljavax/xml/xpath/XPath;

    const-string v1, "@entity"

    invoke-interface {v0, v1}, Ljavax/xml/xpath/XPath;->compile(Ljava/lang/String;)Ljavax/xml/xpath/XPathExpression;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPathEntity:Ljavax/xml/xpath/XPathExpression;

    .line 103
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPath:Ljavax/xml/xpath/XPath;

    const-string v1, "dins:dialog"

    invoke-interface {v0, v1}, Ljavax/xml/xpath/XPath;->compile(Ljava/lang/String;)Ljavax/xml/xpath/XPathExpression;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPathDialog:Ljavax/xml/xpath/XPathExpression;

    .line 104
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPath:Ljavax/xml/xpath/XPath;

    const-string v1, "@id"

    invoke-interface {v0, v1}, Ljavax/xml/xpath/XPath;->compile(Ljava/lang/String;)Ljavax/xml/xpath/XPathExpression;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPathId:Ljavax/xml/xpath/XPathExpression;

    .line 105
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPath:Ljavax/xml/xpath/XPath;

    const-string v1, "@call-id"

    invoke-interface {v0, v1}, Ljavax/xml/xpath/XPath;->compile(Ljava/lang/String;)Ljavax/xml/xpath/XPathExpression;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPathCallId:Ljavax/xml/xpath/XPathExpression;

    .line 106
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPath:Ljavax/xml/xpath/XPath;

    const-string v1, "@local-tag"

    invoke-interface {v0, v1}, Ljavax/xml/xpath/XPath;->compile(Ljava/lang/String;)Ljavax/xml/xpath/XPathExpression;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPathLocalTag:Ljavax/xml/xpath/XPathExpression;

    .line 107
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPath:Ljavax/xml/xpath/XPath;

    const-string v1, "@remote-tag"

    invoke-interface {v0, v1}, Ljavax/xml/xpath/XPath;->compile(Ljava/lang/String;)Ljavax/xml/xpath/XPathExpression;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPathRemoteTag:Ljavax/xml/xpath/XPathExpression;

    .line 108
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPath:Ljavax/xml/xpath/XPath;

    const-string v1, "@direction"

    invoke-interface {v0, v1}, Ljavax/xml/xpath/XPath;->compile(Ljava/lang/String;)Ljavax/xml/xpath/XPathExpression;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPathDirection:Ljavax/xml/xpath/XPathExpression;

    .line 110
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPath:Ljavax/xml/xpath/XPath;

    const-string/jumbo v1, "sa:exclusive"

    invoke-interface {v0, v1}, Ljavax/xml/xpath/XPath;->compile(Ljava/lang/String;)Ljavax/xml/xpath/XPathExpression;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPathExclusive:Ljavax/xml/xpath/XPathExpression;

    .line 112
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPath:Ljavax/xml/xpath/XPath;

    const-string v1, "dins:state"

    invoke-interface {v0, v1}, Ljavax/xml/xpath/XPath;->compile(Ljava/lang/String;)Ljavax/xml/xpath/XPathExpression;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPathState:Ljavax/xml/xpath/XPathExpression;

    .line 113
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPath:Ljavax/xml/xpath/XPath;

    const-string v1, "dins:state/@event"

    invoke-interface {v0, v1}, Ljavax/xml/xpath/XPath;->compile(Ljava/lang/String;)Ljavax/xml/xpath/XPathExpression;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPathEvent:Ljavax/xml/xpath/XPathExpression;

    .line 114
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPath:Ljavax/xml/xpath/XPath;

    const-string v1, "dins:state/@code"

    invoke-interface {v0, v1}, Ljavax/xml/xpath/XPath;->compile(Ljava/lang/String;)Ljavax/xml/xpath/XPathExpression;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPathCode:Ljavax/xml/xpath/XPathExpression;

    .line 116
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPath:Ljavax/xml/xpath/XPath;

    const-string v1, "dins:local/dins:identity"

    invoke-interface {v0, v1}, Ljavax/xml/xpath/XPath;->compile(Ljava/lang/String;)Ljavax/xml/xpath/XPathExpression;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPathLocalIdentity:Ljavax/xml/xpath/XPathExpression;

    .line 117
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPath:Ljavax/xml/xpath/XPath;

    const-string v1, "dins:local/dins:identity/@display-name"

    invoke-interface {v0, v1}, Ljavax/xml/xpath/XPath;->compile(Ljava/lang/String;)Ljavax/xml/xpath/XPathExpression;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPathLocalDisplayName:Ljavax/xml/xpath/XPathExpression;

    .line 118
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPath:Ljavax/xml/xpath/XPath;

    const-string v1, "dins:local/dins:identity/@display"

    invoke-interface {v0, v1}, Ljavax/xml/xpath/XPath;->compile(Ljava/lang/String;)Ljavax/xml/xpath/XPathExpression;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPathLocalDisplay:Ljavax/xml/xpath/XPathExpression;

    .line 119
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPath:Ljavax/xml/xpath/XPath;

    const-string v1, "dins:local/dins:target/@uri"

    invoke-interface {v0, v1}, Ljavax/xml/xpath/XPath;->compile(Ljava/lang/String;)Ljavax/xml/xpath/XPathExpression;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPathLocalUri:Ljavax/xml/xpath/XPathExpression;

    .line 121
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPath:Ljavax/xml/xpath/XPath;

    const-string v1, "dins:local/dins:target"

    invoke-interface {v0, v1}, Ljavax/xml/xpath/XPath;->compile(Ljava/lang/String;)Ljavax/xml/xpath/XPathExpression;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPathLocalTarget:Ljavax/xml/xpath/XPathExpression;

    .line 122
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPath:Ljavax/xml/xpath/XPath;

    const-string v1, "dins:session-description"

    invoke-interface {v0, v1}, Ljavax/xml/xpath/XPath;->compile(Ljava/lang/String;)Ljavax/xml/xpath/XPathExpression;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPathSessionDesc:Ljavax/xml/xpath/XPathExpression;

    .line 124
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPath:Ljavax/xml/xpath/XPath;

    const-string v1, "dins:local/dins:target/dins:param[@pname=\'+sip.instance\']/@pval"

    .line 125
    invoke-interface {v0, v1}, Ljavax/xml/xpath/XPath;->compile(Ljava/lang/String;)Ljavax/xml/xpath/XPathExpression;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPathSipInstance:Ljavax/xml/xpath/XPathExpression;

    .line 127
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPath:Ljavax/xml/xpath/XPath;

    const-string v1, "dins:local/dins:target/dins:param[@pname=\'+sip.rendering\']/@pval"

    .line 128
    invoke-interface {v0, v1}, Ljavax/xml/xpath/XPath;->compile(Ljava/lang/String;)Ljavax/xml/xpath/XPathExpression;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPathSipRendering:Ljavax/xml/xpath/XPathExpression;

    .line 130
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPath:Ljavax/xml/xpath/XPath;

    const-string v1, "dins:local/dins:mediaAttributes"

    invoke-interface {v0, v1}, Ljavax/xml/xpath/XPath;->compile(Ljava/lang/String;)Ljavax/xml/xpath/XPathExpression;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPathMediaAttributes:Ljavax/xml/xpath/XPathExpression;

    .line 131
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPath:Ljavax/xml/xpath/XPath;

    const-string v1, "dins:mediaType"

    invoke-interface {v0, v1}, Ljavax/xml/xpath/XPath;->compile(Ljava/lang/String;)Ljavax/xml/xpath/XPathExpression;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPathMediaType:Ljavax/xml/xpath/XPathExpression;

    .line 132
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPath:Ljavax/xml/xpath/XPath;

    const-string v1, "dins:mediaDirection"

    invoke-interface {v0, v1}, Ljavax/xml/xpath/XPath;->compile(Ljava/lang/String;)Ljavax/xml/xpath/XPathExpression;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPathMediaDirection:Ljavax/xml/xpath/XPathExpression;

    .line 133
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPath:Ljavax/xml/xpath/XPath;

    const-string v1, "dins:port0"

    invoke-interface {v0, v1}, Ljavax/xml/xpath/XPath;->compile(Ljava/lang/String;)Ljavax/xml/xpath/XPathExpression;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPathMediaPortZero:Ljavax/xml/xpath/XPathExpression;

    .line 135
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPath:Ljavax/xml/xpath/XPath;

    const-string v1, "dins:remote/dins:identity"

    invoke-interface {v0, v1}, Ljavax/xml/xpath/XPath;->compile(Ljava/lang/String;)Ljavax/xml/xpath/XPathExpression;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPathRemoteIdentity:Ljavax/xml/xpath/XPathExpression;

    .line 136
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPath:Ljavax/xml/xpath/XPath;

    const-string v1, "dins:remote/dins:identity/@display-name"

    invoke-interface {v0, v1}, Ljavax/xml/xpath/XPath;->compile(Ljava/lang/String;)Ljavax/xml/xpath/XPathExpression;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPathRemoteDisplayName:Ljavax/xml/xpath/XPathExpression;

    .line 137
    iget-object v0, p0, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPath:Ljavax/xml/xpath/XPath;

    const-string v1, "dins:remote/dins:identity/@display"

    invoke-interface {v0, v1}, Ljavax/xml/xpath/XPath;->compile(Ljava/lang/String;)Ljavax/xml/xpath/XPathExpression;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPathRemoteDisplay:Ljavax/xml/xpath/XPathExpression;
    :try_end_0
    .catch Ljavax/xml/xpath/XPathExpressionException; {:try_start_0 .. :try_end_0} :catch_0

    .line 140
    goto :goto_0

    .line 138
    :catch_0
    move-exception v0

    .line 139
    .local v0, "e":Ljavax/xml/xpath/XPathExpressionException;
    sget-object v1, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->LOG_TAG:Ljava/lang/String;

    const-string v2, "XPath compile failed!"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 141
    .end local v0    # "e":Ljavax/xml/xpath/XPathExpressionException;
    :goto_0
    return-void
.end method


# virtual methods
.method public parseDialogInfoXml(Ljava/lang/String;)Lcom/sec/ims/DialogEvent;
    .locals 1
    .param p1, "dialogInfoXml"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/xpath/XPathExpressionException;
        }
    .end annotation

    .line 239
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->parseDialogInfoXml(Ljava/lang/String;I)Lcom/sec/ims/DialogEvent;

    move-result-object v0

    return-object v0
.end method

.method public parseDialogInfoXml(Ljava/lang/String;I)Lcom/sec/ims/DialogEvent;
    .locals 55
    .param p1, "dialogInfoXml"    # Ljava/lang/String;
    .param p2, "mdecType"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/xpath/XPathExpressionException;
        }
    .end annotation

    .line 243
    move-object/from16 v1, p0

    move/from16 v2, p2

    new-instance v0, Lorg/xml/sax/InputSource;

    new-instance v3, Ljava/io/StringReader;

    move-object/from16 v4, p1

    invoke-direct {v3, v4}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v3}, Lorg/xml/sax/InputSource;-><init>(Ljava/io/Reader;)V

    move-object v3, v0

    .line 245
    .local v3, "xmlSource":Lorg/xml/sax/InputSource;
    iget-object v0, v1, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPathDialogInfo:Ljavax/xml/xpath/XPathExpression;

    sget-object v5, Ljavax/xml/xpath/XPathConstants;->NODE:Ljavax/xml/namespace/QName;

    invoke-interface {v0, v3, v5}, Ljavax/xml/xpath/XPathExpression;->evaluate(Lorg/xml/sax/InputSource;Ljavax/xml/namespace/QName;)Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lorg/w3c/dom/Node;

    .line 248
    .local v5, "dialogInfoNode":Lorg/w3c/dom/Node;
    iget-object v0, v1, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPathEntity:Ljavax/xml/xpath/XPathExpression;

    invoke-interface {v0, v5}, Ljavax/xml/xpath/XPathExpression;->evaluate(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    .line 249
    .local v6, "entity":Ljava/lang/String;
    invoke-static {v6}, Lcom/sec/ims/util/ImsUri;->parse(Ljava/lang/String;)Lcom/sec/ims/util/ImsUri;

    move-result-object v7

    .line 250
    .local v7, "uri":Lcom/sec/ims/util/ImsUri;
    invoke-virtual {v7}, Lcom/sec/ims/util/ImsUri;->getMsisdn()Ljava/lang/String;

    move-result-object v0

    .line 251
    .local v0, "msisdn":Ljava/lang/String;
    if-nez v0, :cond_0

    .line 252
    invoke-virtual {v7}, Lcom/sec/ims/util/ImsUri;->getUser()Ljava/lang/String;

    move-result-object v0

    move-object v8, v0

    goto :goto_0

    .line 251
    :cond_0
    move-object v8, v0

    .line 255
    .end local v0    # "msisdn":Ljava/lang/String;
    .local v8, "msisdn":Ljava/lang/String;
    :goto_0
    iget-object v0, v1, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPathDialog:Ljavax/xml/xpath/XPathExpression;

    sget-object v9, Ljavax/xml/xpath/XPathConstants;->NODESET:Ljavax/xml/namespace/QName;

    invoke-interface {v0, v5, v9}, Ljavax/xml/xpath/XPathExpression;->evaluate(Ljava/lang/Object;Ljavax/xml/namespace/QName;)Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Lorg/w3c/dom/NodeList;

    .line 257
    .local v9, "dialogs":Lorg/w3c/dom/NodeList;
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v10, v0

    .line 259
    .local v10, "dialogList":Ljava/util/List;, "Ljava/util/List<Lcom/sec/ims/Dialog;>;"
    const/4 v0, 0x0

    move v11, v0

    .local v11, "i":I
    :goto_1
    invoke-interface {v9}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v0

    if-ge v11, v0, :cond_13

    .line 260
    invoke-interface {v9, v11}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v12

    .line 262
    .local v12, "n":Lorg/w3c/dom/Node;
    const/4 v13, 0x0

    .local v13, "state":I
    const/4 v14, 0x0

    .local v14, "direction":I
    const/4 v15, 0x0

    .local v15, "callType":I
    const/16 v16, 0x0

    .line 263
    .local v16, "callState":I
    const/16 v17, 0x0

    .local v17, "audioDirection":I
    const/16 v18, 0x0

    .line 264
    .local v18, "videoDirection":I
    const-string v19, ""

    .local v19, "dialogId":Ljava/lang/String;
    const-string v20, ""

    .local v20, "deviceId":Ljava/lang/String;
    const-string v21, ""

    .local v21, "sipCallId":Ljava/lang/String;
    const-string v22, ""

    .line 265
    .local v22, "sipLocalTag":Ljava/lang/String;
    const-string v23, ""

    .local v23, "sipRemoteTag":Ljava/lang/String;
    const-string v24, ""

    .local v24, "localUri":Ljava/lang/String;
    const-string v25, ""

    .local v25, "remoteUri":Ljava/lang/String;
    const-string v26, ""

    .line 266
    .local v26, "localDispName":Ljava/lang/String;
    const-string v27, ""

    .local v27, "remoteDispName":Ljava/lang/String;
    const-string v28, ""

    .local v28, "sipRendering":Ljava/lang/String;
    const-string v29, ""

    .line 267
    .local v29, "sessionDesc":Ljava/lang/String;
    const/16 v30, 0x0

    .local v30, "isExclusive":Z
    const/16 v31, 0x0

    .line 270
    .local v31, "isVideoPortZero":Z
    :try_start_0
    iget-object v0, v1, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPathDirection:Ljavax/xml/xpath/XPathExpression;

    invoke-interface {v0, v12}, Ljavax/xml/xpath/XPathExpression;->evaluate(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->convertDialogDirection(Ljava/lang/String;)I

    move-result v0

    move v14, v0

    .line 271
    iget-object v0, v1, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPathState:Ljavax/xml/xpath/XPathExpression;

    invoke-interface {v0, v12}, Ljavax/xml/xpath/XPathExpression;->evaluate(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/text/ParseException; {:try_start_0 .. :try_end_0} :catch_9

    move-object/from16 v32, v3

    .end local v3    # "xmlSource":Lorg/xml/sax/InputSource;
    .local v32, "xmlSource":Lorg/xml/sax/InputSource;
    :try_start_1
    iget-object v3, v1, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPathEvent:Ljavax/xml/xpath/XPathExpression;

    .line 272
    invoke-interface {v3, v12}, Ljavax/xml/xpath/XPathExpression;->evaluate(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, v1, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPathCode:Ljavax/xml/xpath/XPathExpression;

    invoke-interface {v4, v12}, Ljavax/xml/xpath/XPathExpression;->evaluate(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 271
    invoke-direct {v1, v14, v0, v3, v4}, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->convertDialogState(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    move v13, v0

    .line 274
    if-gez v13, :cond_1

    .line 275
    move-object/from16 v35, v5

    goto/16 :goto_c

    .line 278
    :cond_1
    iget-object v0, v1, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPathMediaAttributes:Ljavax/xml/xpath/XPathExpression;

    sget-object v3, Ljavax/xml/xpath/XPathConstants;->NODESET:Ljavax/xml/namespace/QName;

    invoke-interface {v0, v12, v3}, Ljavax/xml/xpath/XPathExpression;->evaluate(Ljava/lang/Object;Ljavax/xml/namespace/QName;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/w3c/dom/NodeList;

    .line 281
    .local v0, "mediaAttributes":Lorg/w3c/dom/NodeList;
    invoke-interface {v0}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v3
    :try_end_1
    .catch Ljava/text/ParseException; {:try_start_1 .. :try_end_1} :catch_8

    if-lez v3, :cond_8

    .line 282
    const/4 v3, 0x0

    move/from16 v33, v3

    move v3, v15

    move/from16 v15, v33

    .local v3, "callType":I
    .local v15, "j":I
    :goto_2
    :try_start_2
    invoke-interface {v0}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v4

    if-ge v15, v4, :cond_7

    .line 283
    invoke-interface {v0, v15}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v4

    .line 284
    .local v4, "media":Lorg/w3c/dom/Node;
    move-object/from16 v34, v0

    .end local v0    # "mediaAttributes":Lorg/w3c/dom/NodeList;
    .local v34, "mediaAttributes":Lorg/w3c/dom/NodeList;
    iget-object v0, v1, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPathMediaType:Ljavax/xml/xpath/XPathExpression;

    invoke-interface {v0, v4}, Ljavax/xml/xpath/XPathExpression;->evaluate(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->convertDialogCallType(Ljava/lang/String;)I

    move-result v0
    :try_end_2
    .catch Ljava/text/ParseException; {:try_start_2 .. :try_end_2} :catch_1

    .line 286
    .local v0, "tmpCallType":I
    if-nez v3, :cond_2

    .line 287
    move v3, v0

    move-object/from16 v35, v5

    goto :goto_3

    .line 288
    :cond_2
    move-object/from16 v35, v5

    const/4 v5, 0x2

    .end local v5    # "dialogInfoNode":Lorg/w3c/dom/Node;
    .local v35, "dialogInfoNode":Lorg/w3c/dom/Node;
    if-eq v3, v5, :cond_3

    if-ne v0, v5, :cond_3

    .line 290
    move v3, v0

    .line 293
    :cond_3
    :goto_3
    const/4 v5, 0x1

    if-eq v0, v5, :cond_6

    const/4 v5, 0x2

    if-eq v0, v5, :cond_4

    .line 307
    :try_start_3
    iget-object v5, v1, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPathMediaDirection:Ljavax/xml/xpath/XPathExpression;

    .line 308
    invoke-interface {v5, v4}, Ljavax/xml/xpath/XPathExpression;->evaluate(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    .line 307
    invoke-direct {v1, v5}, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->convertDialogMediaDirection(Ljava/lang/String;)I

    move-result v5

    move/from16 v17, v5

    .end local v17    # "audioDirection":I
    .local v5, "audioDirection":I
    goto :goto_5

    .line 376
    .end local v0    # "tmpCallType":I
    .end local v4    # "media":Lorg/w3c/dom/Node;
    .end local v5    # "audioDirection":I
    .end local v15    # "j":I
    .end local v34    # "mediaAttributes":Lorg/w3c/dom/NodeList;
    .restart local v17    # "audioDirection":I
    :catch_0
    move-exception v0

    move v15, v3

    move/from16 v5, v16

    move-object/from16 v1, v19

    move-object/from16 v4, v28

    goto/16 :goto_a

    .line 295
    .restart local v0    # "tmpCallType":I
    .restart local v4    # "media":Lorg/w3c/dom/Node;
    .restart local v15    # "j":I
    .restart local v34    # "mediaAttributes":Lorg/w3c/dom/NodeList;
    :cond_4
    iget-object v5, v1, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPathMediaDirection:Ljavax/xml/xpath/XPathExpression;

    .line 296
    invoke-interface {v5, v4}, Ljavax/xml/xpath/XPathExpression;->evaluate(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    .line 295
    invoke-direct {v1, v5}, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->convertDialogMediaDirection(Ljava/lang/String;)I

    move-result v5

    move/from16 v18, v5

    .line 297
    iget-object v5, v1, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPathMediaPortZero:Ljavax/xml/xpath/XPathExpression;

    move/from16 v36, v0

    .end local v0    # "tmpCallType":I
    .local v36, "tmpCallType":I
    sget-object v0, Ljavax/xml/xpath/XPathConstants;->NODESET:Ljavax/xml/namespace/QName;

    invoke-interface {v5, v4, v0}, Ljavax/xml/xpath/XPathExpression;->evaluate(Ljava/lang/Object;Ljavax/xml/namespace/QName;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/w3c/dom/NodeList;

    .line 298
    invoke-interface {v0}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v0

    if-lez v0, :cond_5

    const/4 v0, 0x1

    goto :goto_4

    :cond_5
    const/4 v0, 0x0

    .line 299
    .end local v31    # "isVideoPortZero":Z
    .local v0, "isVideoPortZero":Z
    :goto_4
    move/from16 v31, v0

    goto :goto_5

    .line 302
    .end local v36    # "tmpCallType":I
    .local v0, "tmpCallType":I
    .restart local v31    # "isVideoPortZero":Z
    :cond_6
    move/from16 v36, v0

    .end local v0    # "tmpCallType":I
    .restart local v36    # "tmpCallType":I
    iget-object v0, v1, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPathMediaDirection:Ljavax/xml/xpath/XPathExpression;

    .line 303
    invoke-interface {v0, v4}, Ljavax/xml/xpath/XPathExpression;->evaluate(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 302
    invoke-direct {v1, v0}, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->convertDialogMediaDirection(Ljava/lang/String;)I

    move-result v0
    :try_end_3
    .catch Ljava/text/ParseException; {:try_start_3 .. :try_end_3} :catch_0

    .line 304
    .end local v17    # "audioDirection":I
    .local v0, "audioDirection":I
    move/from16 v17, v0

    .line 282
    .end local v0    # "audioDirection":I
    .end local v4    # "media":Lorg/w3c/dom/Node;
    .end local v36    # "tmpCallType":I
    .restart local v17    # "audioDirection":I
    :goto_5
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v0, v34

    move-object/from16 v5, v35

    goto :goto_2

    .end local v34    # "mediaAttributes":Lorg/w3c/dom/NodeList;
    .end local v35    # "dialogInfoNode":Lorg/w3c/dom/Node;
    .local v0, "mediaAttributes":Lorg/w3c/dom/NodeList;
    .local v5, "dialogInfoNode":Lorg/w3c/dom/Node;
    :cond_7
    move-object/from16 v34, v0

    move-object/from16 v35, v5

    .end local v0    # "mediaAttributes":Lorg/w3c/dom/NodeList;
    .end local v5    # "dialogInfoNode":Lorg/w3c/dom/Node;
    .restart local v34    # "mediaAttributes":Lorg/w3c/dom/NodeList;
    .restart local v35    # "dialogInfoNode":Lorg/w3c/dom/Node;
    move v15, v3

    goto :goto_6

    .line 376
    .end local v15    # "j":I
    .end local v34    # "mediaAttributes":Lorg/w3c/dom/NodeList;
    .end local v35    # "dialogInfoNode":Lorg/w3c/dom/Node;
    .restart local v5    # "dialogInfoNode":Lorg/w3c/dom/Node;
    :catch_1
    move-exception v0

    move-object/from16 v35, v5

    move v15, v3

    move/from16 v5, v16

    move-object/from16 v1, v19

    move-object/from16 v4, v28

    .end local v5    # "dialogInfoNode":Lorg/w3c/dom/Node;
    .restart local v35    # "dialogInfoNode":Lorg/w3c/dom/Node;
    goto/16 :goto_a

    .line 281
    .end local v3    # "callType":I
    .end local v35    # "dialogInfoNode":Lorg/w3c/dom/Node;
    .restart local v0    # "mediaAttributes":Lorg/w3c/dom/NodeList;
    .restart local v5    # "dialogInfoNode":Lorg/w3c/dom/Node;
    .local v15, "callType":I
    :cond_8
    move-object/from16 v34, v0

    move-object/from16 v35, v5

    .line 314
    .end local v0    # "mediaAttributes":Lorg/w3c/dom/NodeList;
    .end local v5    # "dialogInfoNode":Lorg/w3c/dom/Node;
    .restart local v34    # "mediaAttributes":Lorg/w3c/dom/NodeList;
    .restart local v35    # "dialogInfoNode":Lorg/w3c/dom/Node;
    :goto_6
    :try_start_4
    iget-object v0, v1, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPathId:Ljavax/xml/xpath/XPathExpression;

    invoke-interface {v0, v12}, Ljavax/xml/xpath/XPathExpression;->evaluate(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v19, v0

    .line 315
    const/4 v0, 0x2

    if-ne v2, v0, :cond_9

    invoke-virtual/range {v19 .. v19}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_9

    .line 316
    const/16 v0, 0x1f

    .line 317
    .local v0, "primeHash":I
    const/4 v3, 0x1

    .line 318
    .local v3, "fixedId":I
    mul-int/lit8 v4, v3, 0x1f

    invoke-virtual/range {v19 .. v19}, Ljava/lang/String;->hashCode()I

    move-result v5

    const v33, 0x7fffffff

    and-int v5, v5, v33

    add-int/2addr v4, v5

    .line 319
    .end local v3    # "fixedId":I
    .local v4, "fixedId":I
    invoke-static {v4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v19, v3

    .line 321
    .end local v0    # "primeHash":I
    .end local v4    # "fixedId":I
    :cond_9
    iget-object v0, v1, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPathCallId:Ljavax/xml/xpath/XPathExpression;

    invoke-interface {v0, v12}, Ljavax/xml/xpath/XPathExpression;->evaluate(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v21, v0

    .line 322
    iget-object v0, v1, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPathLocalTag:Ljavax/xml/xpath/XPathExpression;

    invoke-interface {v0, v12}, Ljavax/xml/xpath/XPathExpression;->evaluate(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v22, v0

    .line 323
    iget-object v0, v1, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPathRemoteTag:Ljavax/xml/xpath/XPathExpression;

    invoke-interface {v0, v12}, Ljavax/xml/xpath/XPathExpression;->evaluate(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v23, v0

    .line 325
    iget-object v0, v1, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPathLocalIdentity:Ljavax/xml/xpath/XPathExpression;

    invoke-interface {v0, v12}, Ljavax/xml/xpath/XPathExpression;->evaluate(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v24, v0

    .line 326
    iget-object v0, v1, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPathRemoteIdentity:Ljavax/xml/xpath/XPathExpression;

    invoke-interface {v0, v12}, Ljavax/xml/xpath/XPathExpression;->evaluate(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v25, v0

    .line 327
    iget-object v0, v1, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPathLocalDisplay:Ljavax/xml/xpath/XPathExpression;

    invoke-interface {v0, v12}, Ljavax/xml/xpath/XPathExpression;->evaluate(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v26, v0

    .line 328
    iget-object v0, v1, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPathSessionDesc:Ljavax/xml/xpath/XPathExpression;

    invoke-interface {v0, v12}, Ljavax/xml/xpath/XPathExpression;->evaluate(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0
    :try_end_4
    .catch Ljava/text/ParseException; {:try_start_4 .. :try_end_4} :catch_7

    move-object v3, v0

    .line 330
    .end local v29    # "sessionDesc":Ljava/lang/String;
    .local v3, "sessionDesc":Ljava/lang/String;
    :try_start_5
    invoke-static/range {v26 .. v26}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v4, 0x1

    if-ne v0, v4, :cond_a

    .line 331
    iget-object v0, v1, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPathLocalDisplayName:Ljavax/xml/xpath/XPathExpression;

    invoke-interface {v0, v12}, Ljavax/xml/xpath/XPathExpression;->evaluate(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v26, v0

    .line 334
    :cond_a
    iget-object v0, v1, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPathRemoteDisplay:Ljavax/xml/xpath/XPathExpression;

    invoke-interface {v0, v12}, Ljavax/xml/xpath/XPathExpression;->evaluate(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v27, v0

    .line 336
    invoke-static/range {v27 .. v27}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v4, 0x1

    if-ne v0, v4, :cond_b

    .line 337
    iget-object v0, v1, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPathRemoteDisplayName:Ljavax/xml/xpath/XPathExpression;

    invoke-interface {v0, v12}, Ljavax/xml/xpath/XPathExpression;->evaluate(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v27, v0

    .line 340
    :cond_b
    iget-object v0, v1, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPathSipRendering:Ljavax/xml/xpath/XPathExpression;

    invoke-interface {v0, v12}, Ljavax/xml/xpath/XPathExpression;->evaluate(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0
    :try_end_5
    .catch Ljava/text/ParseException; {:try_start_5 .. :try_end_5} :catch_6

    move-object v4, v0

    .line 342
    .end local v28    # "sipRendering":Ljava/lang/String;
    .local v4, "sipRendering":Ljava/lang/String;
    :try_start_6
    invoke-direct {v1, v4}, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->convertDialogCallState(Ljava/lang/String;)I

    move-result v0
    :try_end_6
    .catch Ljava/text/ParseException; {:try_start_6 .. :try_end_6} :catch_5

    move v5, v0

    .line 344
    .end local v16    # "callState":I
    .local v5, "callState":I
    :try_start_7
    iget-object v0, v1, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPathExclusive:Ljavax/xml/xpath/XPathExpression;

    invoke-interface {v0, v12}, Ljavax/xml/xpath/XPathExpression;->evaluate(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v0

    move/from16 v30, v0

    .line 347
    iget-object v0, v1, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPathSipInstance:Ljavax/xml/xpath/XPathExpression;

    invoke-interface {v0, v12}, Ljavax/xml/xpath/XPathExpression;->evaluate(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 348
    .local v0, "sipInstance":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v16

    if-nez v16, :cond_c

    .line 349
    invoke-direct {v1, v0}, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->getDeviceIdFromSipInstanceId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    move-object/from16 v20, v16

    move/from16 v1, v17

    move-object/from16 v16, v0

    .end local v20    # "deviceId":Ljava/lang/String;
    .local v16, "deviceId":Ljava/lang/String;
    goto :goto_7

    .line 351
    .end local v16    # "deviceId":Ljava/lang/String;
    .restart local v20    # "deviceId":Ljava/lang/String;
    :cond_c
    move-object/from16 v16, v0

    .end local v0    # "sipInstance":Ljava/lang/String;
    .local v16, "sipInstance":Ljava/lang/String;
    iget-object v0, v1, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->mXPathLocalTarget:Ljavax/xml/xpath/XPathExpression;

    invoke-interface {v0, v12}, Ljavax/xml/xpath/XPathExpression;->evaluate(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0
    :try_end_7
    .catch Ljava/text/ParseException; {:try_start_7 .. :try_end_7} :catch_4

    .line 354
    .end local v20    # "deviceId":Ljava/lang/String;
    .local v0, "deviceId":Ljava/lang/String;
    if-nez v17, :cond_d

    .line 355
    const/16 v17, 0x4

    .line 357
    :cond_d
    if-nez v15, :cond_e

    .line 358
    const/4 v15, 0x1

    move-object/from16 v20, v0

    move/from16 v1, v17

    goto :goto_7

    .line 357
    :cond_e
    move-object/from16 v20, v0

    move/from16 v1, v17

    .line 362
    .end local v0    # "deviceId":Ljava/lang/String;
    .end local v17    # "audioDirection":I
    .local v1, "audioDirection":I
    .restart local v20    # "deviceId":Ljava/lang/String;
    :goto_7
    const/4 v0, 0x2

    if-ne v2, v0, :cond_11

    :try_start_8
    invoke-virtual/range {v19 .. v19}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_11

    .line 363
    const-string v0, "*31#"

    invoke-virtual {v3, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_f

    const-string v0, "#31#"

    invoke-virtual {v3, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 364
    :cond_f
    const/4 v0, 0x4

    invoke-virtual {v3, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v28
    :try_end_8
    .catch Ljava/text/ParseException; {:try_start_8 .. :try_end_8} :catch_2

    move-object/from16 v29, v28

    .line 365
    .end local v3    # "sessionDesc":Ljava/lang/String;
    .restart local v29    # "sessionDesc":Ljava/lang/String;
    :try_start_9
    sget-object v0, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->LOG_TAG:Ljava/lang/String;

    const-string v3, "Remove CLIR prefix"

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_9
    .catch Ljava/text/ParseException; {:try_start_9 .. :try_end_9} :catch_3

    move-object/from16 v3, v29

    .line 367
    .end local v29    # "sessionDesc":Ljava/lang/String;
    .restart local v3    # "sessionDesc":Ljava/lang/String;
    :cond_10
    :try_start_a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "sip:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v25, v0

    .line 368
    sget-object v0, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->LOG_TAG:Ljava/lang/String;

    const-string v2, "[CMC] Displayname on pulling UI : use session-description value."

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_a
    .catch Ljava/text/ParseException; {:try_start_a .. :try_end_a} :catch_2

    move-object/from16 v29, v3

    goto :goto_8

    .line 376
    .end local v16    # "sipInstance":Ljava/lang/String;
    .end local v34    # "mediaAttributes":Lorg/w3c/dom/NodeList;
    :catch_2
    move-exception v0

    move/from16 v17, v1

    move-object/from16 v29, v3

    move-object/from16 v1, v19

    goto/16 :goto_a

    .line 371
    .restart local v16    # "sipInstance":Ljava/lang/String;
    .restart local v34    # "mediaAttributes":Lorg/w3c/dom/NodeList;
    :cond_11
    move-object/from16 v29, v3

    .end local v3    # "sessionDesc":Ljava/lang/String;
    .restart local v29    # "sessionDesc":Ljava/lang/String;
    :goto_8
    const/4 v0, 0x2

    if-eq v5, v0, :cond_12

    const/4 v0, 0x4

    if-eq v1, v0, :cond_12

    .line 373
    :try_start_b
    sget-object v0, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->LOG_TAG:Ljava/lang/String;

    const-string v2, "HELD call check by Audio Direction"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_b
    .catch Ljava/text/ParseException; {:try_start_b .. :try_end_b} :catch_3

    .line 374
    const/4 v5, 0x2

    goto :goto_9

    .line 376
    .end local v16    # "sipInstance":Ljava/lang/String;
    .end local v34    # "mediaAttributes":Lorg/w3c/dom/NodeList;
    :catch_3
    move-exception v0

    move/from16 v17, v1

    move-object/from16 v1, v19

    goto :goto_a

    .line 378
    :cond_12
    :goto_9
    move/from16 v17, v1

    move-object/from16 v16, v4

    move-object/from16 v1, v19

    goto :goto_b

    .line 376
    .end local v1    # "audioDirection":I
    .end local v29    # "sessionDesc":Ljava/lang/String;
    .restart local v3    # "sessionDesc":Ljava/lang/String;
    .restart local v17    # "audioDirection":I
    :catch_4
    move-exception v0

    move-object/from16 v29, v3

    move-object/from16 v1, v19

    goto :goto_a

    .end local v5    # "callState":I
    .local v16, "callState":I
    :catch_5
    move-exception v0

    move-object/from16 v29, v3

    move/from16 v5, v16

    move-object/from16 v1, v19

    goto :goto_a

    .end local v4    # "sipRendering":Ljava/lang/String;
    .restart local v28    # "sipRendering":Ljava/lang/String;
    :catch_6
    move-exception v0

    move-object/from16 v29, v3

    move/from16 v5, v16

    move-object/from16 v1, v19

    move-object/from16 v4, v28

    goto :goto_a

    .end local v3    # "sessionDesc":Ljava/lang/String;
    .restart local v29    # "sessionDesc":Ljava/lang/String;
    :catch_7
    move-exception v0

    move/from16 v5, v16

    move-object/from16 v1, v19

    move-object/from16 v4, v28

    goto :goto_a

    .end local v35    # "dialogInfoNode":Lorg/w3c/dom/Node;
    .local v5, "dialogInfoNode":Lorg/w3c/dom/Node;
    :catch_8
    move-exception v0

    move-object/from16 v35, v5

    move/from16 v5, v16

    move-object/from16 v1, v19

    move-object/from16 v4, v28

    .end local v5    # "dialogInfoNode":Lorg/w3c/dom/Node;
    .restart local v35    # "dialogInfoNode":Lorg/w3c/dom/Node;
    goto :goto_a

    .end local v32    # "xmlSource":Lorg/xml/sax/InputSource;
    .end local v35    # "dialogInfoNode":Lorg/w3c/dom/Node;
    .local v3, "xmlSource":Lorg/xml/sax/InputSource;
    .restart local v5    # "dialogInfoNode":Lorg/w3c/dom/Node;
    :catch_9
    move-exception v0

    move-object/from16 v32, v3

    move-object/from16 v35, v5

    move/from16 v5, v16

    move-object/from16 v1, v19

    move-object/from16 v4, v28

    .line 377
    .end local v3    # "xmlSource":Lorg/xml/sax/InputSource;
    .end local v16    # "callState":I
    .end local v19    # "dialogId":Ljava/lang/String;
    .end local v28    # "sipRendering":Ljava/lang/String;
    .local v0, "e":Ljava/text/ParseException;
    .local v1, "dialogId":Ljava/lang/String;
    .restart local v4    # "sipRendering":Ljava/lang/String;
    .local v5, "callState":I
    .restart local v32    # "xmlSource":Lorg/xml/sax/InputSource;
    .restart local v35    # "dialogInfoNode":Lorg/w3c/dom/Node;
    :goto_a
    sget-object v2, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->LOG_TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v16, v4

    .end local v4    # "sipRendering":Ljava/lang/String;
    .local v16, "sipRendering":Ljava/lang/String;
    const-string v4, "Parse error for dialog id "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 380
    .end local v0    # "e":Ljava/text/ParseException;
    :goto_b
    new-instance v0, Lcom/sec/ims/Dialog;

    move-object/from16 v36, v0

    move-object/from16 v37, v1

    move-object/from16 v38, v20

    move-object/from16 v39, v21

    move-object/from16 v40, v22

    move-object/from16 v41, v23

    move-object/from16 v42, v24

    move-object/from16 v43, v25

    move-object/from16 v44, v26

    move-object/from16 v45, v27

    move-object/from16 v46, v29

    move/from16 v47, v13

    move/from16 v48, v14

    move/from16 v49, v15

    move/from16 v50, v5

    move/from16 v51, v17

    move/from16 v52, v18

    move/from16 v53, v30

    move/from16 v54, v31

    invoke-direct/range {v36 .. v54}, Lcom/sec/ims/Dialog;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIIIIZZ)V

    invoke-interface {v10, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 259
    .end local v1    # "dialogId":Ljava/lang/String;
    .end local v5    # "callState":I
    .end local v12    # "n":Lorg/w3c/dom/Node;
    .end local v13    # "state":I
    .end local v14    # "direction":I
    .end local v15    # "callType":I
    .end local v16    # "sipRendering":Ljava/lang/String;
    .end local v17    # "audioDirection":I
    .end local v18    # "videoDirection":I
    .end local v20    # "deviceId":Ljava/lang/String;
    .end local v21    # "sipCallId":Ljava/lang/String;
    .end local v22    # "sipLocalTag":Ljava/lang/String;
    .end local v23    # "sipRemoteTag":Ljava/lang/String;
    .end local v24    # "localUri":Ljava/lang/String;
    .end local v25    # "remoteUri":Ljava/lang/String;
    .end local v26    # "localDispName":Ljava/lang/String;
    .end local v27    # "remoteDispName":Ljava/lang/String;
    .end local v29    # "sessionDesc":Ljava/lang/String;
    .end local v30    # "isExclusive":Z
    .end local v31    # "isVideoPortZero":Z
    :goto_c
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v1, p0

    move-object/from16 v4, p1

    move/from16 v2, p2

    move-object/from16 v3, v32

    move-object/from16 v5, v35

    goto/16 :goto_1

    .end local v32    # "xmlSource":Lorg/xml/sax/InputSource;
    .end local v35    # "dialogInfoNode":Lorg/w3c/dom/Node;
    .restart local v3    # "xmlSource":Lorg/xml/sax/InputSource;
    .local v5, "dialogInfoNode":Lorg/w3c/dom/Node;
    :cond_13
    move-object/from16 v32, v3

    .line 386
    .end local v3    # "xmlSource":Lorg/xml/sax/InputSource;
    .end local v11    # "i":I
    .restart local v32    # "xmlSource":Lorg/xml/sax/InputSource;
    new-instance v0, Lcom/sec/ims/DialogEvent;

    invoke-direct {v0, v8, v10}, Lcom/sec/ims/DialogEvent;-><init>(Ljava/lang/String;Ljava/util/List;)V

    .line 387
    .local v0, "de":Lcom/sec/ims/DialogEvent;
    sget-object v1, Lcom/sec/internal/ims/volte2/util/DialogXmlParser;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "parsed dialog xml: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/sec/internal/ims/util/IMSLog;->checker(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 389
    return-object v0
.end method
