.class public Lcom/mady/mmusic/data/PrefsManager;
.super Ljava/lang/Object;
.source "PrefsManager.java"


# static fields
.field public static final BG_ANIME_CYBER:Ljava/lang/String; = "anime_cyber"

.field public static final BG_AURORA:Ljava/lang/String; = "aurora"

.field public static final BG_CUSTOM_IMAGE:Ljava/lang/String; = "custom_image"

.field public static final BG_MATCH_THEME:Ljava/lang/String; = "match_theme"

.field public static final BG_SKY_BLUE:Ljava/lang/String; = "sky_blue"

.field public static final BG_SOFT_GREY:Ljava/lang/String; = "soft_grey"

.field private static final KEY_BASS_BOOST:Ljava/lang/String; = "bass_boost_strength"

.field private static final KEY_BG_IMAGE_URI:Ljava/lang/String; = "background_image_uri"

.field private static final KEY_BG_MODE:Ljava/lang/String; = "background_mode"

.field private static final KEY_CUSTOM_THEMES_JSON:Ljava/lang/String; = "custom_themes_json"

.field private static final KEY_EQ_PRESET:Ljava/lang/String; = "eq_preset_index"

.field private static final KEY_FAVORITES:Ljava/lang/String; = "favorite_song_ids"

.field private static final KEY_GAPLESS:Ljava/lang/String; = "gapless_playback"

.field private static final KEY_LAST_VERSION_CODE:Ljava/lang/String; = "last_seen_version_code"

.field private static final KEY_MIN_DURATION_SEC:Ljava/lang/String; = "min_duration_sec"

.field private static final KEY_PAUSE_UNPLUG:Ljava/lang/String; = "pause_on_unplug"

.field private static final KEY_PLAYBACK_SPEED:Ljava/lang/String; = "playback_speed"

.field private static final KEY_PLAYLISTS:Ljava/lang/String; = "custom_playlists_json"

.field private static final KEY_SHOW_FORMAT_BADGE:Ljava/lang/String; = "show_format_badge"

.field private static final KEY_SKIP_SILENCE:Ljava/lang/String; = "skip_silence"

.field private static final KEY_THEME:Ljava/lang/String; = "theme_id"

.field private static final KEY_VINYL_ART:Ljava/lang/String; = "vinyl_art_mode"

.field private static final PREF_NAME:Ljava/lang/String; = "m_music_prefs"

.field public static final THEME_CARTOON:Ljava/lang/String; = "cartoon"

.field public static final THEME_DARK:Ljava/lang/String; = "dark"

.field public static final THEME_LIGHT:Ljava/lang/String; = "light"


# instance fields
.field private final prefs:Landroid/content/SharedPreferences;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3
    .param p1, "context"    # Landroid/content/Context;

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "m_music_prefs"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lcom/mady/mmusic/data/PrefsManager;->prefs:Landroid/content/SharedPreferences;

    .line 52
    return-void
.end method

.method static synthetic lambda$deleteCustomTheme$1(Ljava/lang/String;Lcom/mady/mmusic/model/CustomTheme;)Z
    .locals 1
    .param p0, "id"    # Ljava/lang/String;
    .param p1, "t"    # Lcom/mady/mmusic/model/CustomTheme;

    .line 269
    iget-object v0, p1, Lcom/mady/mmusic/model/CustomTheme;->id:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method static synthetic lambda$saveCustomTheme$0(Lcom/mady/mmusic/model/CustomTheme;Lcom/mady/mmusic/model/CustomTheme;)Z
    .locals 2
    .param p0, "theme"    # Lcom/mady/mmusic/model/CustomTheme;
    .param p1, "t"    # Lcom/mady/mmusic/model/CustomTheme;

    .line 262
    iget-object v0, p1, Lcom/mady/mmusic/model/CustomTheme;->id:Ljava/lang/String;

    iget-object v1, p0, Lcom/mady/mmusic/model/CustomTheme;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private persistCustomThemes(Ljava/util/List;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mady/mmusic/model/CustomTheme;",
            ">;)V"
        }
    .end annotation

    .line 277
    .local p1, "list":Ljava/util/List;, "Ljava/util/List<Lcom/mady/mmusic/model/CustomTheme;>;"
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 279
    .local v0, "arr":Lorg/json/JSONArray;
    :try_start_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mady/mmusic/model/CustomTheme;

    .line 280
    .local v2, "t":Lcom/mady/mmusic/model/CustomTheme;
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 281
    .local v3, "o":Lorg/json/JSONObject;
    const-string v4, "id"

    iget-object v5, v2, Lcom/mady/mmusic/model/CustomTheme;->id:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 282
    const-string v4, "name"

    iget-object v5, v2, Lcom/mady/mmusic/model/CustomTheme;->name:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 283
    const-string v4, "bgColor"

    iget v5, v2, Lcom/mady/mmusic/model/CustomTheme;->bgColor:I

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 284
    const-string v4, "surfaceColor"

    iget v5, v2, Lcom/mady/mmusic/model/CustomTheme;->surfaceColor:I

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 285
    const-string v4, "accentColor"

    iget v5, v2, Lcom/mady/mmusic/model/CustomTheme;->accentColor:I

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 286
    const-string v4, "isLight"

    iget-boolean v5, v2, Lcom/mady/mmusic/model/CustomTheme;->isLight:Z

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 287
    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 288
    nop

    .end local v2    # "t":Lcom/mady/mmusic/model/CustomTheme;
    .end local v3    # "o":Lorg/json/JSONObject;
    goto :goto_0

    .line 289
    :catch_0
    move-exception v1

    :cond_0
    nop

    .line 290
    iget-object v1, p0, Lcom/mady/mmusic/data/PrefsManager;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "custom_themes_json"

    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 291
    return-void
.end method

.method private saveAllPlaylists(Ljava/util/Map;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;>;)V"
        }
    .end annotation

    .line 208
    .local p1, "map":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/Long;>;>;"
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 210
    .local v0, "arr":Lorg/json/JSONArray;
    :try_start_0
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 211
    .local v2, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/List<Ljava/lang/Long;>;>;"
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 212
    .local v3, "obj":Lorg/json/JSONObject;
    const-string v4, "name"

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 213
    new-instance v4, Lorg/json/JSONArray;

    invoke-direct {v4}, Lorg/json/JSONArray;-><init>()V

    .line 214
    .local v4, "ids":Lorg/json/JSONArray;
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Long;

    .line 215
    .local v6, "id":Ljava/lang/Long;
    invoke-virtual {v4, v6}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 216
    nop

    .end local v6    # "id":Ljava/lang/Long;
    goto :goto_1

    .line 217
    :cond_0
    const-string v5, "ids"

    invoke-virtual {v3, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 218
    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 219
    nop

    .end local v2    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/util/List<Ljava/lang/Long;>;>;"
    .end local v3    # "obj":Lorg/json/JSONObject;
    .end local v4    # "ids":Lorg/json/JSONArray;
    goto :goto_0

    .line 220
    :catch_0
    move-exception v1

    :cond_1
    nop

    .line 221
    iget-object v1, p0, Lcom/mady/mmusic/data/PrefsManager;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "custom_playlists_json"

    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 222
    return-void
.end method


# virtual methods
.method public addSongToPlaylist(Ljava/lang/String;J)V
    .locals 3
    .param p1, "playlistName"    # Ljava/lang/String;
    .param p2, "songId"    # J

    .line 191
    invoke-virtual {p0}, Lcom/mady/mmusic/data/PrefsManager;->getPlaylists()Ljava/util/Map;

    move-result-object v0

    .line 192
    .local v0, "map":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/Long;>;>;"
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 193
    .local v1, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Long;>;"
    if-nez v1, :cond_0

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    move-object v1, v2

    .line 194
    :cond_0
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 195
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 197
    :cond_1
    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 198
    invoke-direct {p0, v0}, Lcom/mady/mmusic/data/PrefsManager;->saveAllPlaylists(Ljava/util/Map;)V

    .line 199
    return-void
.end method

.method public deleteCustomTheme(Ljava/lang/String;)V
    .locals 2
    .param p1, "id"    # Ljava/lang/String;

    .line 268
    invoke-virtual {p0}, Lcom/mady/mmusic/data/PrefsManager;->getCustomThemes()Ljava/util/List;

    move-result-object v0

    .line 269
    .local v0, "list":Ljava/util/List;, "Ljava/util/List<Lcom/mady/mmusic/model/CustomTheme;>;"
    new-instance v1, Lcom/mady/mmusic/data/PrefsManager$$ExternalSyntheticLambda0;

    invoke-direct {v1, p1}, Lcom/mady/mmusic/data/PrefsManager$$ExternalSyntheticLambda0;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->removeIf(Ljava/util/function/Predicate;)Z

    .line 270
    invoke-direct {p0, v0}, Lcom/mady/mmusic/data/PrefsManager;->persistCustomThemes(Ljava/util/List;)V

    .line 271
    invoke-virtual {p0}, Lcom/mady/mmusic/data/PrefsManager;->getThemeId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 272
    const-string v1, "dark"

    invoke-virtual {p0, v1}, Lcom/mady/mmusic/data/PrefsManager;->setThemeId(Ljava/lang/String;)V

    .line 274
    :cond_0
    return-void
.end method

.method public deletePlaylist(Ljava/lang/String;)V
    .locals 1
    .param p1, "name"    # Ljava/lang/String;

    .line 202
    invoke-virtual {p0}, Lcom/mady/mmusic/data/PrefsManager;->getPlaylists()Ljava/util/Map;

    move-result-object v0

    .line 203
    .local v0, "map":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/Long;>;>;"
    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 204
    invoke-direct {p0, v0}, Lcom/mady/mmusic/data/PrefsManager;->saveAllPlaylists(Ljava/util/Map;)V

    .line 205
    return-void
.end method

.method public getBackgroundImageUri()Ljava/lang/String;
    .locals 3

    .line 233
    iget-object v0, p0, Lcom/mady/mmusic/data/PrefsManager;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "background_image_uri"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getBackgroundMode()Ljava/lang/String;
    .locals 3

    .line 225
    iget-object v0, p0, Lcom/mady/mmusic/data/PrefsManager;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "background_mode"

    const-string v2, "match_theme"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getBassBoostStrength()I
    .locals 3

    .line 135
    iget-object v0, p0, Lcom/mady/mmusic/data/PrefsManager;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "bass_boost_strength"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public getCustomThemes()Ljava/util/List;
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mady/mmusic/model/CustomTheme;",
            ">;"
        }
    .end annotation

    .line 241
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 242
    .local v0, "list":Ljava/util/List;, "Ljava/util/List<Lcom/mady/mmusic/model/CustomTheme;>;"
    iget-object v1, p0, Lcom/mady/mmusic/data/PrefsManager;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "custom_themes_json"

    const-string v3, "[]"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 244
    .local v1, "json":Ljava/lang/String;
    :try_start_0
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2, v1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 245
    .local v2, "arr":Lorg/json/JSONArray;
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_0

    .line 246
    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    .line 247
    .local v4, "o":Lorg/json/JSONObject;
    new-instance v12, Lcom/mady/mmusic/model/CustomTheme;

    const-string v5, "id"

    .line 248
    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v5, "name"

    .line 249
    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v5, "bgColor"

    .line 250
    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v8

    const-string v5, "surfaceColor"

    .line 251
    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v9

    const-string v5, "accentColor"

    .line 252
    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v10

    const-string v5, "isLight"

    .line 253
    const/4 v11, 0x0

    invoke-virtual {v4, v5, v11}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v11

    move-object v5, v12

    invoke-direct/range {v5 .. v11}, Lcom/mady/mmusic/model/CustomTheme;-><init>(Ljava/lang/String;Ljava/lang/String;IIIZ)V

    .line 247
    invoke-interface {v0, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 245
    nop

    .end local v4    # "o":Lorg/json/JSONObject;
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .end local v2    # "arr":Lorg/json/JSONArray;
    .end local v3    # "i":I
    :cond_0
    goto :goto_1

    .line 256
    :catch_0
    move-exception v2

    :goto_1
    nop

    .line 257
    return-object v0
.end method

.method public getEqPresetIndex()I
    .locals 3

    .line 127
    iget-object v0, p0, Lcom/mady/mmusic/data/PrefsManager;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "eq_preset_index"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public getFavoriteIds()Ljava/util/Set;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 143
    new-instance v0, Ljava/util/HashSet;

    iget-object v1, p0, Lcom/mady/mmusic/data/PrefsManager;->prefs:Landroid/content/SharedPreferences;

    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    const-string v3, "favorite_song_ids"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public getLastSeenVersionCode()I
    .locals 3

    .line 63
    iget-object v0, p0, Lcom/mady/mmusic/data/PrefsManager;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "last_seen_version_code"

    const/4 v2, -0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public getMinDurationSec()I
    .locals 3

    .line 71
    iget-object v0, p0, Lcom/mady/mmusic/data/PrefsManager;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "min_duration_sec"

    const/16 v2, 0xf

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public getPlaybackSpeed()F
    .locals 3

    .line 103
    iget-object v0, p0, Lcom/mady/mmusic/data/PrefsManager;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "playback_speed"

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    return v0
.end method

.method public getPlaylists()Ljava/util/Map;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;>;"
        }
    .end annotation

    .line 166
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 167
    .local v0, "map":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/Long;>;>;"
    iget-object v1, p0, Lcom/mady/mmusic/data/PrefsManager;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "custom_playlists_json"

    const-string v3, "[]"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 169
    .local v1, "json":Ljava/lang/String;
    :try_start_0
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2, v1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 170
    .local v2, "arr":Lorg/json/JSONArray;
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_1

    .line 171
    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    .line 172
    .local v4, "obj":Lorg/json/JSONObject;
    const-string v5, "name"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 173
    .local v5, "name":Ljava/lang/String;
    const-string v6, "ids"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    .line 174
    .local v6, "ids":Lorg/json/JSONArray;
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 175
    .local v7, "songIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Long;>;"
    const/4 v8, 0x0

    .local v8, "j":I
    :goto_1
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-ge v8, v9, :cond_0

    .line 176
    invoke-virtual {v6, v8}, Lorg/json/JSONArray;->getLong(I)J

    move-result-wide v9

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-interface {v7, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 175
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 178
    .end local v8    # "j":I
    :cond_0
    invoke-interface {v0, v5, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 170
    nop

    .end local v4    # "obj":Lorg/json/JSONObject;
    .end local v5    # "name":Ljava/lang/String;
    .end local v6    # "ids":Lorg/json/JSONArray;
    .end local v7    # "songIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Long;>;"
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .end local v2    # "arr":Lorg/json/JSONArray;
    .end local v3    # "i":I
    :cond_1
    goto :goto_2

    .line 180
    :catch_0
    move-exception v2

    :goto_2
    nop

    .line 181
    return-object v0
.end method

.method public getThemeId()Ljava/lang/String;
    .locals 3

    .line 55
    iget-object v0, p0, Lcom/mady/mmusic/data/PrefsManager;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "theme_id"

    const-string v2, "dark"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public isFavorite(J)Z
    .locals 2
    .param p1, "songId"    # J

    .line 147
    invoke-virtual {p0}, Lcom/mady/mmusic/data/PrefsManager;->getFavoriteIds()Ljava/util/Set;

    move-result-object v0

    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public isGaplessEnabled()Z
    .locals 3

    .line 79
    iget-object v0, p0, Lcom/mady/mmusic/data/PrefsManager;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "gapless_playback"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public isPauseOnUnplug()Z
    .locals 3

    .line 87
    iget-object v0, p0, Lcom/mady/mmusic/data/PrefsManager;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "pause_on_unplug"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public isShowFormatBadge()Z
    .locals 3

    .line 111
    iget-object v0, p0, Lcom/mady/mmusic/data/PrefsManager;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "show_format_badge"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public isSkipSilence()Z
    .locals 3

    .line 95
    iget-object v0, p0, Lcom/mady/mmusic/data/PrefsManager;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "skip_silence"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public isVinylArtMode()Z
    .locals 3

    .line 119
    iget-object v0, p0, Lcom/mady/mmusic/data/PrefsManager;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "vinyl_art_mode"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public saveCustomTheme(Lcom/mady/mmusic/model/CustomTheme;)V
    .locals 2
    .param p1, "theme"    # Lcom/mady/mmusic/model/CustomTheme;

    .line 261
    invoke-virtual {p0}, Lcom/mady/mmusic/data/PrefsManager;->getCustomThemes()Ljava/util/List;

    move-result-object v0

    .line 262
    .local v0, "list":Ljava/util/List;, "Ljava/util/List<Lcom/mady/mmusic/model/CustomTheme;>;"
    new-instance v1, Lcom/mady/mmusic/data/PrefsManager$$ExternalSyntheticLambda1;

    invoke-direct {v1, p1}, Lcom/mady/mmusic/data/PrefsManager$$ExternalSyntheticLambda1;-><init>(Lcom/mady/mmusic/model/CustomTheme;)V

    invoke-interface {v0, v1}, Ljava/util/List;->removeIf(Ljava/util/function/Predicate;)Z

    .line 263
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 264
    invoke-direct {p0, v0}, Lcom/mady/mmusic/data/PrefsManager;->persistCustomThemes(Ljava/util/List;)V

    .line 265
    return-void
.end method

.method public savePlaylist(Ljava/lang/String;Ljava/util/List;)V
    .locals 1
    .param p1, "name"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;)V"
        }
    .end annotation

    .line 185
    .local p2, "songIds":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Long;>;"
    invoke-virtual {p0}, Lcom/mady/mmusic/data/PrefsManager;->getPlaylists()Ljava/util/Map;

    move-result-object v0

    .line 186
    .local v0, "map":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/util/List<Ljava/lang/Long;>;>;"
    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 187
    invoke-direct {p0, v0}, Lcom/mady/mmusic/data/PrefsManager;->saveAllPlaylists(Ljava/util/Map;)V

    .line 188
    return-void
.end method

.method public setBackgroundImageUri(Ljava/lang/String;)V
    .locals 3
    .param p1, "uri"    # Ljava/lang/String;

    .line 237
    iget-object v0, p0, Lcom/mady/mmusic/data/PrefsManager;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    if-eqz p1, :cond_0

    move-object v1, p1

    goto :goto_0

    :cond_0
    const-string v1, ""

    :goto_0
    const-string v2, "background_image_uri"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 238
    return-void
.end method

.method public setBackgroundMode(Ljava/lang/String;)V
    .locals 2
    .param p1, "mode"    # Ljava/lang/String;

    .line 229
    iget-object v0, p0, Lcom/mady/mmusic/data/PrefsManager;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "background_mode"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 230
    return-void
.end method

.method public setBassBoostStrength(I)V
    .locals 2
    .param p1, "strength"    # I

    .line 139
    iget-object v0, p0, Lcom/mady/mmusic/data/PrefsManager;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "bass_boost_strength"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 140
    return-void
.end method

.method public setEqPresetIndex(I)V
    .locals 2
    .param p1, "index"    # I

    .line 131
    iget-object v0, p0, Lcom/mady/mmusic/data/PrefsManager;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "eq_preset_index"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 132
    return-void
.end method

.method public setGaplessEnabled(Z)V
    .locals 2
    .param p1, "enabled"    # Z

    .line 83
    iget-object v0, p0, Lcom/mady/mmusic/data/PrefsManager;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "gapless_playback"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 84
    return-void
.end method

.method public setLastSeenVersionCode(I)V
    .locals 2
    .param p1, "versionCode"    # I

    .line 67
    iget-object v0, p0, Lcom/mady/mmusic/data/PrefsManager;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "last_seen_version_code"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 68
    return-void
.end method

.method public setMinDurationSec(I)V
    .locals 2
    .param p1, "seconds"    # I

    .line 75
    iget-object v0, p0, Lcom/mady/mmusic/data/PrefsManager;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "min_duration_sec"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 76
    return-void
.end method

.method public setPauseOnUnplug(Z)V
    .locals 2
    .param p1, "enabled"    # Z

    .line 91
    iget-object v0, p0, Lcom/mady/mmusic/data/PrefsManager;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "pause_on_unplug"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 92
    return-void
.end method

.method public setPlaybackSpeed(F)V
    .locals 2
    .param p1, "speed"    # F

    .line 107
    iget-object v0, p0, Lcom/mady/mmusic/data/PrefsManager;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "playback_speed"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 108
    return-void
.end method

.method public setShowFormatBadge(Z)V
    .locals 2
    .param p1, "show"    # Z

    .line 115
    iget-object v0, p0, Lcom/mady/mmusic/data/PrefsManager;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "show_format_badge"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 116
    return-void
.end method

.method public setSkipSilence(Z)V
    .locals 2
    .param p1, "enabled"    # Z

    .line 99
    iget-object v0, p0, Lcom/mady/mmusic/data/PrefsManager;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "skip_silence"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 100
    return-void
.end method

.method public setThemeId(Ljava/lang/String;)V
    .locals 2
    .param p1, "themeId"    # Ljava/lang/String;

    .line 59
    iget-object v0, p0, Lcom/mady/mmusic/data/PrefsManager;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "theme_id"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 60
    return-void
.end method

.method public setVinylArtMode(Z)V
    .locals 2
    .param p1, "enabled"    # Z

    .line 123
    iget-object v0, p0, Lcom/mady/mmusic/data/PrefsManager;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "vinyl_art_mode"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 124
    return-void
.end method

.method public toggleFavorite(J)Z
    .locals 5
    .param p1, "songId"    # J

    .line 151
    invoke-virtual {p0}, Lcom/mady/mmusic/data/PrefsManager;->getFavoriteIds()Ljava/util/Set;

    move-result-object v0

    .line 152
    .local v0, "favs":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    .line 154
    .local v1, "key":Ljava/lang/String;
    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 155
    invoke-interface {v0, v1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 156
    const/4 v2, 0x0

    .local v2, "added":Z
    goto :goto_0

    .line 158
    .end local v2    # "added":Z
    :cond_0
    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 159
    const/4 v2, 0x1

    .line 161
    .restart local v2    # "added":Z
    :goto_0
    iget-object v3, p0, Lcom/mady/mmusic/data/PrefsManager;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v4, "favorite_song_ids"

    invoke-interface {v3, v4, v0}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 162
    return v2
.end method

.method public getEnabledTabsMask()I
    .locals 3

    iget-object v0, p0, Lcom/mady/mmusic/data/PrefsManager;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "enabled_tabs_mask"

    const/16 v2, 0x1f

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    and-int/lit8 v0, v0, 0x1f

    if-nez v0, :cond_0

    const/16 v0, 0x1f

    :cond_0
    return v0
.end method

.method public setEnabledTabsMask(I)V
    .locals 2
    .param p1, "mask"    # I

    and-int/lit8 p1, p1, 0x1f

    if-nez p1, :cond_0

    const/4 p1, 0x1

    :cond_0
    iget-object v0, p0, Lcom/mady/mmusic/data/PrefsManager;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "enabled_tabs_mask"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public getAlbumArtShape()I
    .locals 3

    iget-object v0, p0, Lcom/mady/mmusic/data/PrefsManager;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "album_art_shape"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public setAlbumArtShape(I)V
    .locals 2
    .param p1, "shape"    # I

    iget-object v0, p0, Lcom/mady/mmusic/data/PrefsManager;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "album_art_shape"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method


