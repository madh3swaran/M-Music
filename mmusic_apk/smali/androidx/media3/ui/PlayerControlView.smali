.class public Landroidx/media3/ui/PlayerControlView;
.super Landroid/widget/FrameLayout;
.source "PlayerControlView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/media3/ui/PlayerControlView$TextTrackSelectionAdapter;,
        Landroidx/media3/ui/PlayerControlView$AudioTrackSelectionAdapter;,
        Landroidx/media3/ui/PlayerControlView$PlaybackSpeedAdapter;,
        Landroidx/media3/ui/PlayerControlView$SettingsAdapter;,
        Landroidx/media3/ui/PlayerControlView$ComponentListener;,
        Landroidx/media3/ui/PlayerControlView$ProgressUpdateListener;,
        Landroidx/media3/ui/PlayerControlView$OnFullScreenModeChangedListener;,
        Landroidx/media3/ui/PlayerControlView$VisibilityListener;,
        Landroidx/media3/ui/PlayerControlView$TrackInformation;,
        Landroidx/media3/ui/PlayerControlView$SubSettingViewHolder;,
        Landroidx/media3/ui/PlayerControlView$TrackSelectionAdapter;,
        Landroidx/media3/ui/PlayerControlView$SettingViewHolder;
    }
.end annotation


# static fields
.field public static final DEFAULT_REPEAT_TOGGLE_MODES:I = 0x0

.field public static final DEFAULT_SHOW_TIMEOUT_MS:I = 0x1388

.field public static final DEFAULT_TIME_BAR_MIN_UPDATE_INTERVAL_MS:I = 0xc8

.field private static final MAX_UPDATE_INTERVAL_MS:I = 0x3e8

.field public static final MAX_WINDOWS_FOR_MULTI_WINDOW_TIME_BAR:I = 0x64

.field private static final PLAYBACK_SPEEDS:[F

.field private static final SETTINGS_AUDIO_TRACK_SELECTION_POSITION:I = 0x1

.field private static final SETTINGS_PLAYBACK_SPEED_POSITION:I


# instance fields
.field private adGroupTimesMs:[J

.field private final audioTrackButton:Landroid/view/View;

.field private final audioTrackSelectionAdapter:Landroidx/media3/ui/PlayerControlView$AudioTrackSelectionAdapter;

.field private final buttonAlphaDisabled:F

.field private final buttonAlphaEnabled:F

.field private final componentListener:Landroidx/media3/ui/PlayerControlView$ComponentListener;

.field private final controlViewLayoutManager:Landroidx/media3/ui/PlayerControlViewLayoutManager;

.field private currentWindowOffset:J

.field private final durationView:Landroid/widget/TextView;

.field private extraAdGroupTimesMs:[J

.field private extraPlayedAdGroups:[Z

.field private final fastForwardButton:Landroid/view/View;

.field private final fastForwardButtonTextView:Landroid/widget/TextView;

.field private final formatBuilder:Ljava/lang/StringBuilder;

.field private final formatter:Ljava/util/Formatter;

.field private final fullscreenButton:Landroid/widget/ImageView;

.field private final fullscreenEnterContentDescription:Ljava/lang/String;

.field private final fullscreenEnterDrawable:Landroid/graphics/drawable/Drawable;

.field private final fullscreenExitContentDescription:Ljava/lang/String;

.field private final fullscreenExitDrawable:Landroid/graphics/drawable/Drawable;

.field private isAttachedToWindow:Z

.field private isFullscreen:Z

.field private final minimalFullscreenButton:Landroid/widget/ImageView;

.field private multiWindowTimeBar:Z

.field private needToHideBars:Z

.field private final nextButton:Landroid/widget/ImageView;

.field private onFullScreenModeChangedListener:Landroidx/media3/ui/PlayerControlView$OnFullScreenModeChangedListener;

.field private final pauseButtonDrawable:Landroid/graphics/drawable/Drawable;

.field private final period:Landroidx/media3/common/Timeline$Period;

.field private final playButtonDrawable:Landroid/graphics/drawable/Drawable;

.field private final playPauseButton:Landroid/widget/ImageView;

.field private final playbackSpeedAdapter:Landroidx/media3/ui/PlayerControlView$PlaybackSpeedAdapter;

.field private final playbackSpeedButton:Landroid/view/View;

.field private playedAdGroups:[Z

.field private player:Landroidx/media3/common/Player;

.field private final positionView:Landroid/widget/TextView;

.field private final previousButton:Landroid/widget/ImageView;

.field private progressUpdateListener:Landroidx/media3/ui/PlayerControlView$ProgressUpdateListener;

.field private final repeatAllButtonContentDescription:Ljava/lang/String;

.field private final repeatAllButtonDrawable:Landroid/graphics/drawable/Drawable;

.field private final repeatOffButtonContentDescription:Ljava/lang/String;

.field private final repeatOffButtonDrawable:Landroid/graphics/drawable/Drawable;

.field private final repeatOneButtonContentDescription:Ljava/lang/String;

.field private final repeatOneButtonDrawable:Landroid/graphics/drawable/Drawable;

.field private final repeatToggleButton:Landroid/widget/ImageView;

.field private repeatToggleModes:I

.field private final resources:Landroid/content/res/Resources;

.field private final rewindButton:Landroid/view/View;

.field private final rewindButtonTextView:Landroid/widget/TextView;

.field private scrubbing:Z

.field private final settingsAdapter:Landroidx/media3/ui/PlayerControlView$SettingsAdapter;

.field private final settingsButton:Landroid/view/View;

.field private final settingsView:Landroidx/recyclerview/widget/RecyclerView;

.field private final settingsWindow:Landroid/widget/PopupWindow;

.field private final settingsWindowMargin:I

.field private showMultiWindowTimeBar:Z

.field private showPlayButtonIfSuppressed:Z

.field private showTimeoutMs:I

.field private final shuffleButton:Landroid/widget/ImageView;

.field private final shuffleOffButtonDrawable:Landroid/graphics/drawable/Drawable;

.field private final shuffleOffContentDescription:Ljava/lang/String;

.field private final shuffleOnButtonDrawable:Landroid/graphics/drawable/Drawable;

.field private final shuffleOnContentDescription:Ljava/lang/String;

.field private final subtitleButton:Landroid/widget/ImageView;

.field private final subtitleOffButtonDrawable:Landroid/graphics/drawable/Drawable;

.field private final subtitleOffContentDescription:Ljava/lang/String;

.field private final subtitleOnButtonDrawable:Landroid/graphics/drawable/Drawable;

.field private final subtitleOnContentDescription:Ljava/lang/String;

.field private final textTrackSelectionAdapter:Landroidx/media3/ui/PlayerControlView$TextTrackSelectionAdapter;

.field private final timeBar:Landroidx/media3/ui/TimeBar;

.field private timeBarMinUpdateIntervalMs:I

.field private final trackNameProvider:Landroidx/media3/ui/TrackNameProvider;

.field private final updateProgressAction:Ljava/lang/Runnable;

.field private final visibilityListeners:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Landroidx/media3/ui/PlayerControlView$VisibilityListener;",
            ">;"
        }
    .end annotation
.end field

.field private final vrButton:Landroid/widget/ImageView;

.field private final window:Landroidx/media3/common/Timeline$Window;


# direct methods
.method public static synthetic $r8$lambda$KhCtrIPwnfekhKTmchWRbwQURM4(Landroidx/media3/ui/PlayerControlView;Landroid/view/View;IIIIIIII)V
    .locals 0

    invoke-direct/range {p0 .. p9}, Landroidx/media3/ui/PlayerControlView;->onLayoutChange(Landroid/view/View;IIIIIIII)V

    return-void
.end method

.method public static synthetic $r8$lambda$fA_GCUtqcqNfkXcjodDFOHMvm0o(Landroidx/media3/ui/PlayerControlView;)V
    .locals 0

    invoke-direct {p0}, Landroidx/media3/ui/PlayerControlView;->updateProgress()V

    return-void
.end method

.method public static synthetic $r8$lambda$mIBsYqyl1jVkZycUoNSySZ3hOj8(Landroidx/media3/ui/PlayerControlView;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Landroidx/media3/ui/PlayerControlView;->onFullscreenButtonClicked(Landroid/view/View;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 293
    const-string v0, "media3.ui"

    invoke-static {v0}, Landroidx/media3/common/MediaLibraryInfo;->registerModule(Ljava/lang/String;)V

    .line 359
    const/4 v0, 0x7

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    sput-object v0, Landroidx/media3/ui/PlayerControlView;->PLAYBACK_SPEEDS:[F

    return-void

    :array_0
    .array-data 4
        0x3e800000    # 0.25f
        0x3f000000    # 0.5f
        0x3f400000    # 0.75f
        0x3f800000    # 1.0f
        0x3fa00000    # 1.25f
        0x3fc00000    # 1.5f
        0x40000000    # 2.0f
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .line 455
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Landroidx/media3/ui/PlayerControlView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 456
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .line 459
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Landroidx/media3/ui/PlayerControlView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 460
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;
    .param p3, "defStyleAttr"    # I

    .line 463
    invoke-direct {p0, p1, p2, p3, p2}, Landroidx/media3/ui/PlayerControlView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;ILandroid/util/AttributeSet;)V

    .line 464
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;ILandroid/util/AttributeSet;)V
    .locals 47
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;
    .param p3, "defStyleAttr"    # I
    .param p4, "playbackAttrs"    # Landroid/util/AttributeSet;

    .line 480
    move-object/from16 v1, p0

    move-object/from16 v8, p1

    move-object/from16 v9, p4

    invoke-direct/range {p0 .. p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 481
    sget v2, Landroidx/media3/ui/R$layout;->exo_player_control_view:I

    .line 482
    .local v2, "controllerLayoutId":I
    sget v3, Landroidx/media3/ui/R$drawable;->exo_styled_controls_play:I

    .line 483
    .local v3, "playDrawableResId":I
    sget v4, Landroidx/media3/ui/R$drawable;->exo_styled_controls_pause:I

    .line 484
    .local v4, "pauseDrawableResId":I
    sget v5, Landroidx/media3/ui/R$drawable;->exo_styled_controls_next:I

    .line 485
    .local v5, "nextDrawableResId":I
    sget v6, Landroidx/media3/ui/R$drawable;->exo_styled_controls_simple_fastforward:I

    .line 486
    .local v6, "fastForwardDrawableResId":I
    sget v7, Landroidx/media3/ui/R$drawable;->exo_styled_controls_previous:I

    .line 487
    .local v7, "previousDrawableResId":I
    sget v10, Landroidx/media3/ui/R$drawable;->exo_styled_controls_simple_rewind:I

    .line 488
    .local v10, "rewindDrawableResId":I
    sget v11, Landroidx/media3/ui/R$drawable;->exo_styled_controls_fullscreen_exit:I

    .line 489
    .local v11, "fullscreenExitDrawableResId":I
    sget v12, Landroidx/media3/ui/R$drawable;->exo_styled_controls_fullscreen_enter:I

    .line 490
    .local v12, "fullscreenEnterDrawableResId":I
    sget v13, Landroidx/media3/ui/R$drawable;->exo_styled_controls_repeat_off:I

    .line 491
    .local v13, "repeatOffDrawableResId":I
    sget v14, Landroidx/media3/ui/R$drawable;->exo_styled_controls_repeat_one:I

    .line 492
    .local v14, "repeatOneDrawableResId":I
    sget v15, Landroidx/media3/ui/R$drawable;->exo_styled_controls_repeat_all:I

    .line 493
    .local v15, "repeatAllDrawableResId":I
    sget v8, Landroidx/media3/ui/R$drawable;->exo_styled_controls_shuffle_on:I

    .line 494
    .local v8, "shuffleOnDrawableResId":I
    move/from16 v16, v8

    .end local v8    # "shuffleOnDrawableResId":I
    .local v16, "shuffleOnDrawableResId":I
    sget v8, Landroidx/media3/ui/R$drawable;->exo_styled_controls_shuffle_off:I

    .line 495
    .local v8, "shuffleOffDrawableResId":I
    move/from16 v17, v8

    .end local v8    # "shuffleOffDrawableResId":I
    .local v17, "shuffleOffDrawableResId":I
    sget v8, Landroidx/media3/ui/R$drawable;->exo_styled_controls_subtitle_on:I

    .line 496
    .local v8, "subtitleOnDrawableResId":I
    move/from16 v18, v8

    .end local v8    # "subtitleOnDrawableResId":I
    .local v18, "subtitleOnDrawableResId":I
    sget v8, Landroidx/media3/ui/R$drawable;->exo_styled_controls_subtitle_off:I

    .line 497
    .local v8, "subtitleOffDrawableResId":I
    move/from16 v19, v8

    .end local v8    # "subtitleOffDrawableResId":I
    .local v19, "subtitleOffDrawableResId":I
    sget v8, Landroidx/media3/ui/R$drawable;->exo_styled_controls_vr:I

    .line 499
    .local v8, "vrDrawableResId":I
    const/4 v0, 0x1

    iput-boolean v0, v1, Landroidx/media3/ui/PlayerControlView;->showPlayButtonIfSuppressed:Z

    .line 500
    const/16 v0, 0x1388

    iput v0, v1, Landroidx/media3/ui/PlayerControlView;->showTimeoutMs:I

    .line 501
    const/4 v0, 0x0

    iput v0, v1, Landroidx/media3/ui/PlayerControlView;->repeatToggleModes:I

    .line 502
    const/16 v0, 0xc8

    iput v0, v1, Landroidx/media3/ui/PlayerControlView;->timeBarMinUpdateIntervalMs:I

    .line 503
    const/4 v1, 0x1

    .line 504
    .local v1, "showRewindButton":Z
    move/from16 v20, v1

    .end local v1    # "showRewindButton":Z
    .local v20, "showRewindButton":Z
    const/4 v1, 0x1

    .line 505
    .local v1, "showFastForwardButton":Z
    move/from16 v21, v1

    .end local v1    # "showFastForwardButton":Z
    .local v21, "showFastForwardButton":Z
    const/4 v1, 0x1

    .line 506
    .local v1, "showPreviousButton":Z
    move/from16 v22, v1

    .end local v1    # "showPreviousButton":Z
    .local v22, "showPreviousButton":Z
    const/4 v1, 0x1

    .line 507
    .local v1, "showNextButton":Z
    move/from16 v23, v1

    .end local v1    # "showNextButton":Z
    .local v23, "showNextButton":Z
    const/4 v1, 0x0

    .line 508
    .local v1, "showShuffleButton":Z
    move/from16 v24, v1

    .end local v1    # "showShuffleButton":Z
    .local v24, "showShuffleButton":Z
    const/4 v1, 0x0

    .line 509
    .local v1, "showSubtitleButton":Z
    move/from16 v25, v1

    .end local v1    # "showSubtitleButton":Z
    .local v25, "showSubtitleButton":Z
    const/4 v1, 0x1

    .line 510
    .local v1, "animationEnabled":Z
    move/from16 v26, v1

    .end local v1    # "animationEnabled":Z
    .local v26, "animationEnabled":Z
    const/4 v1, 0x0

    .line 512
    .local v1, "showVrButton":Z
    if-eqz v9, :cond_0

    .line 513
    nop

    .line 515
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v0

    move/from16 v27, v1

    .end local v1    # "showVrButton":Z
    .local v27, "showVrButton":Z
    sget-object v1, Landroidx/media3/ui/R$styleable;->PlayerControlView:[I

    .line 516
    move/from16 v28, v8

    move/from16 v29, v15

    const/4 v15, 0x0

    move/from16 v8, p3

    .end local v8    # "vrDrawableResId":I
    .end local v15    # "repeatAllDrawableResId":I
    .local v28, "vrDrawableResId":I
    .local v29, "repeatAllDrawableResId":I
    invoke-virtual {v0, v9, v1, v8, v15}, Landroid/content/res/Resources$Theme;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object v1

    .line 519
    .local v1, "a":Landroid/content/res/TypedArray;
    :try_start_0
    sget v0, Landroidx/media3/ui/R$styleable;->PlayerControlView_controller_layout_id:I

    .line 520
    invoke-virtual {v1, v0, v2}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    move v2, v0

    .line 521
    sget v0, Landroidx/media3/ui/R$styleable;->PlayerControlView_play_icon:I

    .line 522
    invoke-virtual {v1, v0, v3}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_12

    move v3, v0

    .line 523
    :try_start_1
    sget v0, Landroidx/media3/ui/R$styleable;->PlayerControlView_pause_icon:I

    .line 524
    invoke-virtual {v1, v0, v4}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    move v4, v0

    .line 525
    sget v0, Landroidx/media3/ui/R$styleable;->PlayerControlView_next_icon:I

    .line 526
    invoke-virtual {v1, v0, v5}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    move v5, v0

    .line 527
    sget v0, Landroidx/media3/ui/R$styleable;->PlayerControlView_fastforward_icon:I

    .line 528
    invoke-virtual {v1, v0, v6}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    move v6, v0

    .line 530
    sget v0, Landroidx/media3/ui/R$styleable;->PlayerControlView_previous_icon:I

    .line 531
    invoke-virtual {v1, v0, v7}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    move v7, v0

    .line 532
    sget v0, Landroidx/media3/ui/R$styleable;->PlayerControlView_rewind_icon:I

    .line 533
    invoke-virtual {v1, v0, v10}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    move v10, v0

    .line 534
    sget v0, Landroidx/media3/ui/R$styleable;->PlayerControlView_fullscreen_exit_icon:I

    .line 535
    invoke-virtual {v1, v0, v11}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    move v11, v0

    .line 537
    sget v0, Landroidx/media3/ui/R$styleable;->PlayerControlView_fullscreen_enter_icon:I

    .line 538
    invoke-virtual {v1, v0, v12}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    move v12, v0

    .line 540
    sget v0, Landroidx/media3/ui/R$styleable;->PlayerControlView_repeat_off_icon:I

    .line 541
    invoke-virtual {v1, v0, v13}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    move v13, v0

    .line 542
    sget v0, Landroidx/media3/ui/R$styleable;->PlayerControlView_repeat_one_icon:I

    .line 543
    invoke-virtual {v1, v0, v14}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    move v14, v0

    .line 544
    sget v0, Landroidx/media3/ui/R$styleable;->PlayerControlView_repeat_all_icon:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_11

    .line 545
    move/from16 v15, v29

    .end local v29    # "repeatAllDrawableResId":I
    .restart local v15    # "repeatAllDrawableResId":I
    :try_start_2
    invoke-virtual {v1, v0, v15}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    move v15, v0

    .line 546
    sget v0, Landroidx/media3/ui/R$styleable;->PlayerControlView_shuffle_on_icon:I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_10

    .line 547
    move/from16 v29, v2

    move/from16 v2, v16

    .end local v16    # "shuffleOnDrawableResId":I
    .local v2, "shuffleOnDrawableResId":I
    .local v29, "controllerLayoutId":I
    :try_start_3
    invoke-virtual {v1, v0, v2}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    move v2, v0

    .line 548
    sget v0, Landroidx/media3/ui/R$styleable;->PlayerControlView_shuffle_off_icon:I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_f

    .line 549
    move/from16 v16, v2

    move/from16 v2, v17

    .end local v17    # "shuffleOffDrawableResId":I
    .local v2, "shuffleOffDrawableResId":I
    .restart local v16    # "shuffleOnDrawableResId":I
    :try_start_4
    invoke-virtual {v1, v0, v2}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    move v2, v0

    .line 551
    sget v0, Landroidx/media3/ui/R$styleable;->PlayerControlView_subtitle_on_icon:I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_e

    .line 552
    move/from16 v17, v2

    move/from16 v2, v18

    .end local v18    # "subtitleOnDrawableResId":I
    .local v2, "subtitleOnDrawableResId":I
    .restart local v17    # "shuffleOffDrawableResId":I
    :try_start_5
    invoke-virtual {v1, v0, v2}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    move v2, v0

    .line 554
    sget v0, Landroidx/media3/ui/R$styleable;->PlayerControlView_subtitle_off_icon:I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_d

    .line 555
    move/from16 v18, v2

    move/from16 v2, v19

    .end local v19    # "subtitleOffDrawableResId":I
    .local v2, "subtitleOffDrawableResId":I
    .restart local v18    # "subtitleOnDrawableResId":I
    :try_start_6
    invoke-virtual {v1, v0, v2}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    move v2, v0

    .line 557
    sget v0, Landroidx/media3/ui/R$styleable;->PlayerControlView_vr_icon:I
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_c

    move/from16 v19, v2

    move/from16 v2, v28

    .end local v28    # "vrDrawableResId":I
    .local v2, "vrDrawableResId":I
    .restart local v19    # "subtitleOffDrawableResId":I
    :try_start_7
    invoke-virtual {v1, v0, v2}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_b

    move v2, v0

    .line 558
    :try_start_8
    sget v0, Landroidx/media3/ui/R$styleable;->PlayerControlView_show_timeout:I
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_a

    move/from16 v28, v2

    move/from16 v30, v3

    move/from16 v2, v20

    move/from16 v20, v5

    move-object/from16 v5, p0

    .end local v3    # "playDrawableResId":I
    .end local v5    # "nextDrawableResId":I
    .local v2, "showRewindButton":Z
    .local v20, "nextDrawableResId":I
    .restart local v28    # "vrDrawableResId":I
    .local v30, "playDrawableResId":I
    :try_start_9
    iget v3, v5, Landroidx/media3/ui/PlayerControlView;->showTimeoutMs:I

    invoke-virtual {v1, v0, v3}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v0

    iput v0, v5, Landroidx/media3/ui/PlayerControlView;->showTimeoutMs:I

    .line 559
    iget v0, v5, Landroidx/media3/ui/PlayerControlView;->repeatToggleModes:I

    invoke-static {v1, v0}, Landroidx/media3/ui/PlayerControlView;->getRepeatToggleModes(Landroid/content/res/TypedArray;I)I

    move-result v0

    iput v0, v5, Landroidx/media3/ui/PlayerControlView;->repeatToggleModes:I

    .line 560
    sget v0, Landroidx/media3/ui/R$styleable;->PlayerControlView_show_rewind_button:I

    .line 561
    invoke-virtual {v1, v0, v2}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    move v2, v0

    .line 562
    sget v0, Landroidx/media3/ui/R$styleable;->PlayerControlView_show_fastforward_button:I
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_9

    .line 563
    move/from16 v3, v21

    .end local v21    # "showFastForwardButton":Z
    .local v3, "showFastForwardButton":Z
    :try_start_a
    invoke-virtual {v1, v0, v3}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    move v3, v0

    .line 565
    sget v0, Landroidx/media3/ui/R$styleable;->PlayerControlView_show_previous_button:I
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_8

    .line 566
    move/from16 v21, v2

    move/from16 v2, v22

    .end local v22    # "showPreviousButton":Z
    .local v2, "showPreviousButton":Z
    .local v21, "showRewindButton":Z
    :try_start_b
    invoke-virtual {v1, v0, v2}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    move v2, v0

    .line 567
    sget v0, Landroidx/media3/ui/R$styleable;->PlayerControlView_show_next_button:I
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_7

    .line 568
    move/from16 v22, v2

    move/from16 v2, v23

    .end local v23    # "showNextButton":Z
    .local v2, "showNextButton":Z
    .restart local v22    # "showPreviousButton":Z
    :try_start_c
    invoke-virtual {v1, v0, v2}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    move v2, v0

    .line 569
    sget v0, Landroidx/media3/ui/R$styleable;->PlayerControlView_show_shuffle_button:I
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    .line 570
    move/from16 v23, v2

    move/from16 v2, v24

    .end local v24    # "showShuffleButton":Z
    .local v2, "showShuffleButton":Z
    .restart local v23    # "showNextButton":Z
    :try_start_d
    invoke-virtual {v1, v0, v2}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    move v2, v0

    .line 571
    sget v0, Landroidx/media3/ui/R$styleable;->PlayerControlView_show_subtitle_button:I
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_5

    .line 572
    move/from16 v24, v2

    move/from16 v2, v25

    .end local v25    # "showSubtitleButton":Z
    .local v2, "showSubtitleButton":Z
    .restart local v24    # "showShuffleButton":Z
    :try_start_e
    invoke-virtual {v1, v0, v2}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    move v2, v0

    .line 573
    sget v0, Landroidx/media3/ui/R$styleable;->PlayerControlView_show_vr_button:I
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_4

    move/from16 v25, v2

    move/from16 v2, v27

    .end local v27    # "showVrButton":Z
    .local v2, "showVrButton":Z
    .restart local v25    # "showSubtitleButton":Z
    :try_start_f
    invoke-virtual {v1, v0, v2}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_3

    move v2, v0

    .line 574
    :try_start_10
    sget v0, Landroidx/media3/ui/R$styleable;->PlayerControlView_time_bar_min_update_interval:I
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_2

    move/from16 v27, v2

    .end local v2    # "showVrButton":Z
    .restart local v27    # "showVrButton":Z
    :try_start_11
    iget v2, v5, Landroidx/media3/ui/PlayerControlView;->timeBarMinUpdateIntervalMs:I

    .line 575
    invoke-virtual {v1, v0, v2}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v0

    .line 574
    invoke-virtual {v5, v0}, Landroidx/media3/ui/PlayerControlView;->setTimeBarMinUpdateInterval(I)V

    .line 578
    sget v0, Landroidx/media3/ui/R$styleable;->PlayerControlView_animation_enabled:I
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_1

    .line 579
    move/from16 v2, v26

    .end local v26    # "animationEnabled":Z
    .local v2, "animationEnabled":Z
    :try_start_12
    invoke-virtual {v1, v0, v2}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_0

    .line 581
    .end local v2    # "animationEnabled":Z
    .local v0, "animationEnabled":Z
    invoke-virtual {v1}, Landroid/content/res/TypedArray;->recycle()V

    .line 582
    move v1, v0

    move v2, v6

    move/from16 v31, v7

    move/from16 v37, v10

    move/from16 v38, v11

    move/from16 v39, v12

    move/from16 v40, v13

    move/from16 v41, v14

    move/from16 v42, v15

    move/from16 v33, v16

    move/from16 v34, v17

    move/from16 v35, v18

    move/from16 v36, v19

    move/from16 v0, v21

    move/from16 v11, v22

    move/from16 v12, v23

    move/from16 v13, v24

    move/from16 v14, v25

    move/from16 v15, v27

    move/from16 v32, v28

    move/from16 v7, v29

    move/from16 v6, v30

    move v10, v3

    move/from16 v3, v20

    goto/16 :goto_1

    .line 581
    .end local v0    # "animationEnabled":Z
    .restart local v2    # "animationEnabled":Z
    :catchall_0
    move-exception v0

    move/from16 v26, v2

    move/from16 v2, v27

    move/from16 v27, v28

    goto/16 :goto_0

    .end local v2    # "animationEnabled":Z
    .restart local v26    # "animationEnabled":Z
    :catchall_1
    move-exception v0

    move/from16 v2, v26

    move/from16 v2, v27

    move/from16 v27, v28

    .end local v26    # "animationEnabled":Z
    .restart local v2    # "animationEnabled":Z
    goto/16 :goto_0

    .end local v27    # "showVrButton":Z
    .local v2, "showVrButton":Z
    .restart local v26    # "animationEnabled":Z
    :catchall_2
    move-exception v0

    move/from16 v27, v2

    move/from16 v2, v26

    move/from16 v2, v27

    move/from16 v27, v28

    .end local v26    # "animationEnabled":Z
    .local v2, "animationEnabled":Z
    .restart local v27    # "showVrButton":Z
    goto/16 :goto_0

    .end local v27    # "showVrButton":Z
    .local v2, "showVrButton":Z
    .restart local v26    # "animationEnabled":Z
    :catchall_3
    move-exception v0

    move/from16 v27, v28

    goto/16 :goto_0

    .end local v25    # "showSubtitleButton":Z
    .local v2, "showSubtitleButton":Z
    .restart local v27    # "showVrButton":Z
    :catchall_4
    move-exception v0

    move/from16 v25, v2

    move/from16 v2, v27

    move/from16 v27, v28

    .end local v27    # "showVrButton":Z
    .local v2, "showVrButton":Z
    .restart local v25    # "showSubtitleButton":Z
    goto/16 :goto_0

    .end local v24    # "showShuffleButton":Z
    .local v2, "showShuffleButton":Z
    .restart local v27    # "showVrButton":Z
    :catchall_5
    move-exception v0

    move/from16 v24, v2

    move/from16 v2, v27

    move/from16 v27, v28

    .end local v27    # "showVrButton":Z
    .local v2, "showVrButton":Z
    .restart local v24    # "showShuffleButton":Z
    goto/16 :goto_0

    .end local v23    # "showNextButton":Z
    .local v2, "showNextButton":Z
    .restart local v27    # "showVrButton":Z
    :catchall_6
    move-exception v0

    move/from16 v23, v2

    move/from16 v2, v27

    move/from16 v27, v28

    .end local v27    # "showVrButton":Z
    .local v2, "showVrButton":Z
    .restart local v23    # "showNextButton":Z
    goto/16 :goto_0

    .end local v22    # "showPreviousButton":Z
    .local v2, "showPreviousButton":Z
    .restart local v27    # "showVrButton":Z
    :catchall_7
    move-exception v0

    move/from16 v22, v2

    move/from16 v2, v27

    move/from16 v27, v28

    .end local v27    # "showVrButton":Z
    .local v2, "showVrButton":Z
    .restart local v22    # "showPreviousButton":Z
    goto/16 :goto_0

    .end local v21    # "showRewindButton":Z
    .local v2, "showRewindButton":Z
    .restart local v27    # "showVrButton":Z
    :catchall_8
    move-exception v0

    move/from16 v21, v2

    move/from16 v2, v27

    move/from16 v27, v28

    .end local v27    # "showVrButton":Z
    .local v2, "showVrButton":Z
    .restart local v21    # "showRewindButton":Z
    goto/16 :goto_0

    .end local v3    # "showFastForwardButton":Z
    .local v2, "showRewindButton":Z
    .local v21, "showFastForwardButton":Z
    .restart local v27    # "showVrButton":Z
    :catchall_9
    move-exception v0

    move/from16 v3, v21

    move/from16 v21, v2

    move/from16 v2, v27

    move/from16 v27, v28

    .end local v27    # "showVrButton":Z
    .local v2, "showVrButton":Z
    .restart local v3    # "showFastForwardButton":Z
    .local v21, "showRewindButton":Z
    goto/16 :goto_0

    .end local v28    # "vrDrawableResId":I
    .end local v30    # "playDrawableResId":I
    .local v2, "vrDrawableResId":I
    .local v3, "playDrawableResId":I
    .restart local v5    # "nextDrawableResId":I
    .local v20, "showRewindButton":Z
    .local v21, "showFastForwardButton":Z
    .restart local v27    # "showVrButton":Z
    :catchall_a
    move-exception v0

    move/from16 v28, v2

    move/from16 v30, v3

    move/from16 v3, v21

    move/from16 v2, v27

    move/from16 v21, v20

    move/from16 v20, v5

    move-object/from16 v5, p0

    move/from16 v27, v28

    .end local v5    # "nextDrawableResId":I
    .end local v27    # "showVrButton":Z
    .local v2, "showVrButton":Z
    .local v3, "showFastForwardButton":Z
    .local v20, "nextDrawableResId":I
    .local v21, "showRewindButton":Z
    .restart local v28    # "vrDrawableResId":I
    .restart local v30    # "playDrawableResId":I
    goto/16 :goto_0

    .end local v28    # "vrDrawableResId":I
    .end local v30    # "playDrawableResId":I
    .local v2, "vrDrawableResId":I
    .local v3, "playDrawableResId":I
    .restart local v5    # "nextDrawableResId":I
    .local v20, "showRewindButton":Z
    .local v21, "showFastForwardButton":Z
    .restart local v27    # "showVrButton":Z
    :catchall_b
    move-exception v0

    move/from16 v30, v3

    move/from16 v3, v21

    move/from16 v21, v20

    move/from16 v20, v5

    move-object/from16 v5, p0

    move/from16 v46, v27

    move/from16 v27, v2

    move/from16 v2, v46

    .end local v5    # "nextDrawableResId":I
    .local v2, "showVrButton":Z
    .local v3, "showFastForwardButton":Z
    .local v20, "nextDrawableResId":I
    .local v21, "showRewindButton":Z
    .local v27, "vrDrawableResId":I
    .restart local v30    # "playDrawableResId":I
    goto/16 :goto_0

    .end local v19    # "subtitleOffDrawableResId":I
    .end local v30    # "playDrawableResId":I
    .local v2, "subtitleOffDrawableResId":I
    .local v3, "playDrawableResId":I
    .restart local v5    # "nextDrawableResId":I
    .local v20, "showRewindButton":Z
    .local v21, "showFastForwardButton":Z
    .local v27, "showVrButton":Z
    .restart local v28    # "vrDrawableResId":I
    :catchall_c
    move-exception v0

    move/from16 v19, v2

    move/from16 v30, v3

    move/from16 v3, v21

    move/from16 v2, v27

    move/from16 v27, v28

    move/from16 v21, v20

    move/from16 v20, v5

    move-object/from16 v5, p0

    .end local v5    # "nextDrawableResId":I
    .end local v28    # "vrDrawableResId":I
    .local v2, "showVrButton":Z
    .local v3, "showFastForwardButton":Z
    .restart local v19    # "subtitleOffDrawableResId":I
    .local v20, "nextDrawableResId":I
    .local v21, "showRewindButton":Z
    .local v27, "vrDrawableResId":I
    .restart local v30    # "playDrawableResId":I
    goto/16 :goto_0

    .end local v18    # "subtitleOnDrawableResId":I
    .end local v30    # "playDrawableResId":I
    .local v2, "subtitleOnDrawableResId":I
    .local v3, "playDrawableResId":I
    .restart local v5    # "nextDrawableResId":I
    .local v20, "showRewindButton":Z
    .local v21, "showFastForwardButton":Z
    .local v27, "showVrButton":Z
    .restart local v28    # "vrDrawableResId":I
    :catchall_d
    move-exception v0

    move/from16 v18, v2

    move/from16 v30, v3

    move/from16 v3, v21

    move/from16 v2, v27

    move/from16 v27, v28

    move/from16 v21, v20

    move/from16 v20, v5

    move-object/from16 v5, p0

    .end local v5    # "nextDrawableResId":I
    .end local v28    # "vrDrawableResId":I
    .local v2, "showVrButton":Z
    .local v3, "showFastForwardButton":Z
    .restart local v18    # "subtitleOnDrawableResId":I
    .local v20, "nextDrawableResId":I
    .local v21, "showRewindButton":Z
    .local v27, "vrDrawableResId":I
    .restart local v30    # "playDrawableResId":I
    goto/16 :goto_0

    .end local v17    # "shuffleOffDrawableResId":I
    .end local v30    # "playDrawableResId":I
    .local v2, "shuffleOffDrawableResId":I
    .local v3, "playDrawableResId":I
    .restart local v5    # "nextDrawableResId":I
    .local v20, "showRewindButton":Z
    .local v21, "showFastForwardButton":Z
    .local v27, "showVrButton":Z
    .restart local v28    # "vrDrawableResId":I
    :catchall_e
    move-exception v0

    move/from16 v17, v2

    move/from16 v30, v3

    move/from16 v3, v21

    move/from16 v2, v27

    move/from16 v27, v28

    move/from16 v21, v20

    move/from16 v20, v5

    move-object/from16 v5, p0

    .end local v5    # "nextDrawableResId":I
    .end local v28    # "vrDrawableResId":I
    .local v2, "showVrButton":Z
    .local v3, "showFastForwardButton":Z
    .restart local v17    # "shuffleOffDrawableResId":I
    .local v20, "nextDrawableResId":I
    .local v21, "showRewindButton":Z
    .local v27, "vrDrawableResId":I
    .restart local v30    # "playDrawableResId":I
    goto :goto_0

    .end local v16    # "shuffleOnDrawableResId":I
    .end local v30    # "playDrawableResId":I
    .local v2, "shuffleOnDrawableResId":I
    .local v3, "playDrawableResId":I
    .restart local v5    # "nextDrawableResId":I
    .local v20, "showRewindButton":Z
    .local v21, "showFastForwardButton":Z
    .local v27, "showVrButton":Z
    .restart local v28    # "vrDrawableResId":I
    :catchall_f
    move-exception v0

    move/from16 v16, v2

    move/from16 v30, v3

    move/from16 v3, v21

    move/from16 v2, v27

    move/from16 v27, v28

    move/from16 v21, v20

    move/from16 v20, v5

    move-object/from16 v5, p0

    .end local v5    # "nextDrawableResId":I
    .end local v28    # "vrDrawableResId":I
    .local v2, "showVrButton":Z
    .local v3, "showFastForwardButton":Z
    .restart local v16    # "shuffleOnDrawableResId":I
    .local v20, "nextDrawableResId":I
    .local v21, "showRewindButton":Z
    .local v27, "vrDrawableResId":I
    .restart local v30    # "playDrawableResId":I
    goto :goto_0

    .end local v29    # "controllerLayoutId":I
    .end local v30    # "playDrawableResId":I
    .local v2, "controllerLayoutId":I
    .local v3, "playDrawableResId":I
    .restart local v5    # "nextDrawableResId":I
    .local v20, "showRewindButton":Z
    .local v21, "showFastForwardButton":Z
    .local v27, "showVrButton":Z
    .restart local v28    # "vrDrawableResId":I
    :catchall_10
    move-exception v0

    move/from16 v29, v2

    move/from16 v30, v3

    move/from16 v3, v21

    move/from16 v2, v27

    move/from16 v27, v28

    move/from16 v21, v20

    move/from16 v20, v5

    move-object/from16 v5, p0

    .end local v5    # "nextDrawableResId":I
    .end local v28    # "vrDrawableResId":I
    .local v2, "showVrButton":Z
    .local v3, "showFastForwardButton":Z
    .local v20, "nextDrawableResId":I
    .local v21, "showRewindButton":Z
    .local v27, "vrDrawableResId":I
    .restart local v29    # "controllerLayoutId":I
    .restart local v30    # "playDrawableResId":I
    goto :goto_0

    .end local v15    # "repeatAllDrawableResId":I
    .end local v30    # "playDrawableResId":I
    .local v2, "controllerLayoutId":I
    .local v3, "playDrawableResId":I
    .restart local v5    # "nextDrawableResId":I
    .local v20, "showRewindButton":Z
    .local v21, "showFastForwardButton":Z
    .local v27, "showVrButton":Z
    .restart local v28    # "vrDrawableResId":I
    .local v29, "repeatAllDrawableResId":I
    :catchall_11
    move-exception v0

    move/from16 v30, v3

    move/from16 v3, v21

    move/from16 v15, v29

    move/from16 v29, v2

    move/from16 v21, v20

    move/from16 v2, v27

    move/from16 v27, v28

    move/from16 v20, v5

    move-object/from16 v5, p0

    .end local v5    # "nextDrawableResId":I
    .end local v28    # "vrDrawableResId":I
    .local v2, "showVrButton":Z
    .local v3, "showFastForwardButton":Z
    .restart local v15    # "repeatAllDrawableResId":I
    .local v20, "nextDrawableResId":I
    .local v21, "showRewindButton":Z
    .local v27, "vrDrawableResId":I
    .local v29, "controllerLayoutId":I
    .restart local v30    # "playDrawableResId":I
    goto :goto_0

    .end local v15    # "repeatAllDrawableResId":I
    .end local v30    # "playDrawableResId":I
    .local v2, "controllerLayoutId":I
    .local v3, "playDrawableResId":I
    .restart local v5    # "nextDrawableResId":I
    .local v20, "showRewindButton":Z
    .local v21, "showFastForwardButton":Z
    .local v27, "showVrButton":Z
    .restart local v28    # "vrDrawableResId":I
    .local v29, "repeatAllDrawableResId":I
    :catchall_12
    move-exception v0

    move/from16 v15, v29

    move/from16 v29, v2

    move/from16 v2, v27

    move/from16 v27, v28

    move/from16 v28, v21

    move/from16 v21, v20

    move/from16 v20, v5

    move-object/from16 v5, p0

    move/from16 v30, v3

    move/from16 v3, v28

    .end local v5    # "nextDrawableResId":I
    .end local v28    # "vrDrawableResId":I
    .local v2, "showVrButton":Z
    .local v3, "showFastForwardButton":Z
    .restart local v15    # "repeatAllDrawableResId":I
    .local v20, "nextDrawableResId":I
    .local v21, "showRewindButton":Z
    .local v27, "vrDrawableResId":I
    .local v29, "controllerLayoutId":I
    .restart local v30    # "playDrawableResId":I
    :goto_0
    invoke-virtual {v1}, Landroid/content/res/TypedArray;->recycle()V

    .line 582
    throw v0

    .line 512
    .end local v27    # "vrDrawableResId":I
    .end local v29    # "controllerLayoutId":I
    .end local v30    # "playDrawableResId":I
    .local v1, "showVrButton":Z
    .local v2, "controllerLayoutId":I
    .local v3, "playDrawableResId":I
    .restart local v5    # "nextDrawableResId":I
    .restart local v8    # "vrDrawableResId":I
    .local v20, "showRewindButton":Z
    .local v21, "showFastForwardButton":Z
    :cond_0
    move/from16 v29, v2

    move/from16 v27, v8

    move/from16 v28, v21

    move/from16 v8, p3

    move v2, v1

    move/from16 v21, v20

    move/from16 v20, v5

    move-object/from16 v5, p0

    .end local v1    # "showVrButton":Z
    .end local v5    # "nextDrawableResId":I
    .end local v8    # "vrDrawableResId":I
    .local v2, "showVrButton":Z
    .local v20, "nextDrawableResId":I
    .local v21, "showRewindButton":Z
    .restart local v27    # "vrDrawableResId":I
    .local v28, "showFastForwardButton":Z
    .restart local v29    # "controllerLayoutId":I
    move/from16 v31, v7

    move/from16 v37, v10

    move/from16 v38, v11

    move/from16 v39, v12

    move/from16 v40, v13

    move/from16 v41, v14

    move/from16 v42, v15

    move/from16 v33, v16

    move/from16 v34, v17

    move/from16 v35, v18

    move/from16 v36, v19

    move/from16 v0, v21

    move/from16 v11, v22

    move/from16 v12, v23

    move/from16 v13, v24

    move/from16 v14, v25

    move/from16 v1, v26

    move/from16 v32, v27

    move/from16 v10, v28

    move/from16 v7, v29

    move v15, v2

    move v2, v6

    move v6, v3

    move/from16 v3, v20

    .line 585
    .end local v16    # "shuffleOnDrawableResId":I
    .end local v17    # "shuffleOffDrawableResId":I
    .end local v18    # "subtitleOnDrawableResId":I
    .end local v19    # "subtitleOffDrawableResId":I
    .end local v20    # "nextDrawableResId":I
    .end local v21    # "showRewindButton":Z
    .end local v22    # "showPreviousButton":Z
    .end local v23    # "showNextButton":Z
    .end local v24    # "showShuffleButton":Z
    .end local v25    # "showSubtitleButton":Z
    .end local v26    # "animationEnabled":Z
    .end local v27    # "vrDrawableResId":I
    .end local v28    # "showFastForwardButton":Z
    .end local v29    # "controllerLayoutId":I
    .local v0, "showRewindButton":Z
    .local v1, "animationEnabled":Z
    .local v2, "fastForwardDrawableResId":I
    .local v3, "nextDrawableResId":I
    .local v6, "playDrawableResId":I
    .local v7, "controllerLayoutId":I
    .local v10, "showFastForwardButton":Z
    .local v11, "showPreviousButton":Z
    .local v12, "showNextButton":Z
    .local v13, "showShuffleButton":Z
    .local v14, "showSubtitleButton":Z
    .local v15, "showVrButton":Z
    .local v31, "previousDrawableResId":I
    .local v32, "vrDrawableResId":I
    .local v33, "shuffleOnDrawableResId":I
    .local v34, "shuffleOffDrawableResId":I
    .local v35, "subtitleOnDrawableResId":I
    .local v36, "subtitleOffDrawableResId":I
    .local v37, "rewindDrawableResId":I
    .local v38, "fullscreenExitDrawableResId":I
    .local v39, "fullscreenEnterDrawableResId":I
    .local v40, "repeatOffDrawableResId":I
    .local v41, "repeatOneDrawableResId":I
    .local v42, "repeatAllDrawableResId":I
    :goto_1
    move/from16 v16, v2

    .end local v2    # "fastForwardDrawableResId":I
    .local v16, "fastForwardDrawableResId":I
    invoke-static/range {p1 .. p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v2

    invoke-virtual {v2, v7, v5}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    .line 586
    const/high16 v2, 0x40000

    invoke-virtual {v5, v2}, Landroidx/media3/ui/PlayerControlView;->setDescendantFocusability(I)V

    .line 588
    new-instance v2, Landroidx/media3/ui/PlayerControlView$ComponentListener;

    move/from16 v17, v4

    .end local v4    # "pauseDrawableResId":I
    .local v17, "pauseDrawableResId":I
    const/4 v4, 0x0

    invoke-direct {v2, v5, v4}, Landroidx/media3/ui/PlayerControlView$ComponentListener;-><init>(Landroidx/media3/ui/PlayerControlView;Landroidx/media3/ui/PlayerControlView$1;)V

    iput-object v2, v5, Landroidx/media3/ui/PlayerControlView;->componentListener:Landroidx/media3/ui/PlayerControlView$ComponentListener;

    .line 589
    new-instance v2, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v2}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v2, v5, Landroidx/media3/ui/PlayerControlView;->visibilityListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 590
    new-instance v2, Landroidx/media3/common/Timeline$Period;

    invoke-direct {v2}, Landroidx/media3/common/Timeline$Period;-><init>()V

    iput-object v2, v5, Landroidx/media3/ui/PlayerControlView;->period:Landroidx/media3/common/Timeline$Period;

    .line 591
    new-instance v2, Landroidx/media3/common/Timeline$Window;

    invoke-direct {v2}, Landroidx/media3/common/Timeline$Window;-><init>()V

    iput-object v2, v5, Landroidx/media3/ui/PlayerControlView;->window:Landroidx/media3/common/Timeline$Window;

    .line 592
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v2, v5, Landroidx/media3/ui/PlayerControlView;->formatBuilder:Ljava/lang/StringBuilder;

    .line 593
    new-instance v2, Ljava/util/Formatter;

    iget-object v4, v5, Landroidx/media3/ui/PlayerControlView;->formatBuilder:Ljava/lang/StringBuilder;

    move/from16 v19, v3

    .end local v3    # "nextDrawableResId":I
    .local v19, "nextDrawableResId":I
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v3

    invoke-direct {v2, v4, v3}, Ljava/util/Formatter;-><init>(Ljava/lang/Appendable;Ljava/util/Locale;)V

    iput-object v2, v5, Landroidx/media3/ui/PlayerControlView;->formatter:Ljava/util/Formatter;

    .line 594
    const/4 v2, 0x0

    new-array v3, v2, [J

    iput-object v3, v5, Landroidx/media3/ui/PlayerControlView;->adGroupTimesMs:[J

    .line 595
    new-array v3, v2, [Z

    iput-object v3, v5, Landroidx/media3/ui/PlayerControlView;->playedAdGroups:[Z

    .line 596
    new-array v3, v2, [J

    iput-object v3, v5, Landroidx/media3/ui/PlayerControlView;->extraAdGroupTimesMs:[J

    .line 597
    new-array v3, v2, [Z

    iput-object v3, v5, Landroidx/media3/ui/PlayerControlView;->extraPlayedAdGroups:[Z

    .line 598
    new-instance v2, Landroidx/media3/ui/PlayerControlView$$ExternalSyntheticLambda0;

    invoke-direct {v2, v5}, Landroidx/media3/ui/PlayerControlView$$ExternalSyntheticLambda0;-><init>(Landroidx/media3/ui/PlayerControlView;)V

    iput-object v2, v5, Landroidx/media3/ui/PlayerControlView;->updateProgressAction:Ljava/lang/Runnable;

    .line 600
    sget v2, Landroidx/media3/ui/R$id;->exo_duration:I

    invoke-virtual {v5, v2}, Landroidx/media3/ui/PlayerControlView;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, v5, Landroidx/media3/ui/PlayerControlView;->durationView:Landroid/widget/TextView;

    .line 601
    sget v2, Landroidx/media3/ui/R$id;->exo_position:I

    invoke-virtual {v5, v2}, Landroidx/media3/ui/PlayerControlView;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, v5, Landroidx/media3/ui/PlayerControlView;->positionView:Landroid/widget/TextView;

    .line 603
    sget v2, Landroidx/media3/ui/R$id;->exo_subtitle:I

    invoke-virtual {v5, v2}, Landroidx/media3/ui/PlayerControlView;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    iput-object v2, v5, Landroidx/media3/ui/PlayerControlView;->subtitleButton:Landroid/widget/ImageView;

    .line 604
    iget-object v2, v5, Landroidx/media3/ui/PlayerControlView;->subtitleButton:Landroid/widget/ImageView;

    if-eqz v2, :cond_1

    .line 605
    iget-object v2, v5, Landroidx/media3/ui/PlayerControlView;->subtitleButton:Landroid/widget/ImageView;

    iget-object v3, v5, Landroidx/media3/ui/PlayerControlView;->componentListener:Landroidx/media3/ui/PlayerControlView$ComponentListener;

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 608
    :cond_1
    sget v2, Landroidx/media3/ui/R$id;->exo_fullscreen:I

    invoke-virtual {v5, v2}, Landroidx/media3/ui/PlayerControlView;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    iput-object v2, v5, Landroidx/media3/ui/PlayerControlView;->fullscreenButton:Landroid/widget/ImageView;

    .line 609
    iget-object v2, v5, Landroidx/media3/ui/PlayerControlView;->fullscreenButton:Landroid/widget/ImageView;

    new-instance v3, Landroidx/media3/ui/PlayerControlView$$ExternalSyntheticLambda1;

    invoke-direct {v3, v5}, Landroidx/media3/ui/PlayerControlView$$ExternalSyntheticLambda1;-><init>(Landroidx/media3/ui/PlayerControlView;)V

    invoke-static {v2, v3}, Landroidx/media3/ui/PlayerControlView;->initializeFullscreenButton(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    .line 610
    sget v2, Landroidx/media3/ui/R$id;->exo_minimal_fullscreen:I

    invoke-virtual {v5, v2}, Landroidx/media3/ui/PlayerControlView;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    iput-object v2, v5, Landroidx/media3/ui/PlayerControlView;->minimalFullscreenButton:Landroid/widget/ImageView;

    .line 611
    iget-object v2, v5, Landroidx/media3/ui/PlayerControlView;->minimalFullscreenButton:Landroid/widget/ImageView;

    new-instance v3, Landroidx/media3/ui/PlayerControlView$$ExternalSyntheticLambda1;

    invoke-direct {v3, v5}, Landroidx/media3/ui/PlayerControlView$$ExternalSyntheticLambda1;-><init>(Landroidx/media3/ui/PlayerControlView;)V

    invoke-static {v2, v3}, Landroidx/media3/ui/PlayerControlView;->initializeFullscreenButton(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    .line 613
    sget v2, Landroidx/media3/ui/R$id;->exo_settings:I

    invoke-virtual {v5, v2}, Landroidx/media3/ui/PlayerControlView;->findViewById(I)Landroid/view/View;

    move-result-object v2

    iput-object v2, v5, Landroidx/media3/ui/PlayerControlView;->settingsButton:Landroid/view/View;

    .line 614
    iget-object v2, v5, Landroidx/media3/ui/PlayerControlView;->settingsButton:Landroid/view/View;

    if-eqz v2, :cond_2

    .line 615
    iget-object v2, v5, Landroidx/media3/ui/PlayerControlView;->settingsButton:Landroid/view/View;

    iget-object v3, v5, Landroidx/media3/ui/PlayerControlView;->componentListener:Landroidx/media3/ui/PlayerControlView$ComponentListener;

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 618
    :cond_2
    sget v2, Landroidx/media3/ui/R$id;->exo_playback_speed:I

    invoke-virtual {v5, v2}, Landroidx/media3/ui/PlayerControlView;->findViewById(I)Landroid/view/View;

    move-result-object v2

    iput-object v2, v5, Landroidx/media3/ui/PlayerControlView;->playbackSpeedButton:Landroid/view/View;

    .line 619
    iget-object v2, v5, Landroidx/media3/ui/PlayerControlView;->playbackSpeedButton:Landroid/view/View;

    if-eqz v2, :cond_3

    .line 620
    iget-object v2, v5, Landroidx/media3/ui/PlayerControlView;->playbackSpeedButton:Landroid/view/View;

    iget-object v3, v5, Landroidx/media3/ui/PlayerControlView;->componentListener:Landroidx/media3/ui/PlayerControlView$ComponentListener;

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 623
    :cond_3
    sget v2, Landroidx/media3/ui/R$id;->exo_audio_track:I

    invoke-virtual {v5, v2}, Landroidx/media3/ui/PlayerControlView;->findViewById(I)Landroid/view/View;

    move-result-object v2

    iput-object v2, v5, Landroidx/media3/ui/PlayerControlView;->audioTrackButton:Landroid/view/View;

    .line 624
    iget-object v2, v5, Landroidx/media3/ui/PlayerControlView;->audioTrackButton:Landroid/view/View;

    if-eqz v2, :cond_4

    .line 625
    iget-object v2, v5, Landroidx/media3/ui/PlayerControlView;->audioTrackButton:Landroid/view/View;

    iget-object v3, v5, Landroidx/media3/ui/PlayerControlView;->componentListener:Landroidx/media3/ui/PlayerControlView$ComponentListener;

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 628
    :cond_4
    sget v2, Landroidx/media3/ui/R$id;->exo_progress:I

    invoke-virtual {v5, v2}, Landroidx/media3/ui/PlayerControlView;->findViewById(I)Landroid/view/View;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Landroidx/media3/ui/TimeBar;

    .line 629
    .local v4, "customTimeBar":Landroidx/media3/ui/TimeBar;
    sget v2, Landroidx/media3/ui/R$id;->exo_progress_placeholder:I

    invoke-virtual {v5, v2}, Landroidx/media3/ui/PlayerControlView;->findViewById(I)Landroid/view/View;

    move-result-object v3

    .line 630
    .local v3, "timeBarPlaceholder":Landroid/view/View;
    if-eqz v4, :cond_5

    .line 631
    iput-object v4, v5, Landroidx/media3/ui/PlayerControlView;->timeBar:Landroidx/media3/ui/TimeBar;

    move-object v9, v5

    move/from16 v45, v6

    move/from16 v29, v7

    move/from16 v43, v16

    move/from16 v8, v17

    move/from16 v44, v19

    move-object/from16 v17, v4

    move-object v4, v3

    goto :goto_2

    .line 632
    :cond_5
    if-eqz v3, :cond_6

    .line 635
    new-instance v20, Landroidx/media3/ui/DefaultTimeBar;

    const/16 v21, 0x0

    sget v22, Landroidx/media3/ui/R$style;->ExoStyledControls_TimeBar:I

    const/16 v23, 0x0

    move/from16 v43, v16

    .end local v16    # "fastForwardDrawableResId":I
    .local v43, "fastForwardDrawableResId":I
    move-object/from16 v2, v20

    move-object/from16 v16, v3

    move/from16 v44, v19

    .end local v3    # "timeBarPlaceholder":Landroid/view/View;
    .end local v19    # "nextDrawableResId":I
    .local v16, "timeBarPlaceholder":Landroid/view/View;
    .local v44, "nextDrawableResId":I
    move-object/from16 v3, p1

    move/from16 v8, v17

    const/4 v9, 0x0

    move-object/from16 v17, v4

    .end local v4    # "customTimeBar":Landroidx/media3/ui/TimeBar;
    .local v8, "pauseDrawableResId":I
    .local v17, "customTimeBar":Landroidx/media3/ui/TimeBar;
    move-object/from16 v4, v23

    move-object v9, v5

    move/from16 v5, v21

    move/from16 v45, v6

    .end local v6    # "playDrawableResId":I
    .local v45, "playDrawableResId":I
    move-object/from16 v6, p4

    move/from16 v29, v7

    .end local v7    # "controllerLayoutId":I
    .restart local v29    # "controllerLayoutId":I
    move/from16 v7, v22

    invoke-direct/range {v2 .. v7}, Landroidx/media3/ui/DefaultTimeBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;ILandroid/util/AttributeSet;I)V

    .line 637
    .local v2, "defaultTimeBar":Landroidx/media3/ui/DefaultTimeBar;
    sget v3, Landroidx/media3/ui/R$id;->exo_progress:I

    invoke-virtual {v2, v3}, Landroidx/media3/ui/DefaultTimeBar;->setId(I)V

    .line 638
    invoke-virtual/range {v16 .. v16}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroidx/media3/ui/DefaultTimeBar;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 639
    invoke-virtual/range {v16 .. v16}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    check-cast v3, Landroid/view/ViewGroup;

    .line 640
    .local v3, "parent":Landroid/view/ViewGroup;
    move-object/from16 v4, v16

    .end local v16    # "timeBarPlaceholder":Landroid/view/View;
    .local v4, "timeBarPlaceholder":Landroid/view/View;
    invoke-virtual {v3, v4}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v5

    .line 641
    .local v5, "timeBarIndex":I
    invoke-virtual {v3, v4}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 642
    invoke-virtual {v3, v2, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    .line 643
    iput-object v2, v9, Landroidx/media3/ui/PlayerControlView;->timeBar:Landroidx/media3/ui/TimeBar;

    .line 644
    .end local v2    # "defaultTimeBar":Landroidx/media3/ui/DefaultTimeBar;
    .end local v3    # "parent":Landroid/view/ViewGroup;
    .end local v5    # "timeBarIndex":I
    goto :goto_2

    .line 645
    .end local v8    # "pauseDrawableResId":I
    .end local v29    # "controllerLayoutId":I
    .end local v43    # "fastForwardDrawableResId":I
    .end local v44    # "nextDrawableResId":I
    .end local v45    # "playDrawableResId":I
    .local v3, "timeBarPlaceholder":Landroid/view/View;
    .local v4, "customTimeBar":Landroidx/media3/ui/TimeBar;
    .restart local v6    # "playDrawableResId":I
    .restart local v7    # "controllerLayoutId":I
    .local v16, "fastForwardDrawableResId":I
    .local v17, "pauseDrawableResId":I
    .restart local v19    # "nextDrawableResId":I
    :cond_6
    move-object v9, v5

    move/from16 v45, v6

    move/from16 v29, v7

    move/from16 v43, v16

    move/from16 v8, v17

    move/from16 v44, v19

    move-object/from16 v17, v4

    move-object v4, v3

    .end local v3    # "timeBarPlaceholder":Landroid/view/View;
    .end local v6    # "playDrawableResId":I
    .end local v7    # "controllerLayoutId":I
    .end local v16    # "fastForwardDrawableResId":I
    .end local v19    # "nextDrawableResId":I
    .local v4, "timeBarPlaceholder":Landroid/view/View;
    .restart local v8    # "pauseDrawableResId":I
    .local v17, "customTimeBar":Landroidx/media3/ui/TimeBar;
    .restart local v29    # "controllerLayoutId":I
    .restart local v43    # "fastForwardDrawableResId":I
    .restart local v44    # "nextDrawableResId":I
    .restart local v45    # "playDrawableResId":I
    const/4 v2, 0x0

    iput-object v2, v9, Landroidx/media3/ui/PlayerControlView;->timeBar:Landroidx/media3/ui/TimeBar;

    .line 647
    :goto_2
    iget-object v2, v9, Landroidx/media3/ui/PlayerControlView;->timeBar:Landroidx/media3/ui/TimeBar;

    if-eqz v2, :cond_7

    .line 648
    iget-object v2, v9, Landroidx/media3/ui/PlayerControlView;->timeBar:Landroidx/media3/ui/TimeBar;

    iget-object v3, v9, Landroidx/media3/ui/PlayerControlView;->componentListener:Landroidx/media3/ui/PlayerControlView$ComponentListener;

    invoke-interface {v2, v3}, Landroidx/media3/ui/TimeBar;->addListener(Landroidx/media3/ui/TimeBar$OnScrubListener;)V

    .line 651
    :cond_7
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    iput-object v2, v9, Landroidx/media3/ui/PlayerControlView;->resources:Landroid/content/res/Resources;

    .line 652
    sget v2, Landroidx/media3/ui/R$id;->exo_play_pause:I

    invoke-virtual {v9, v2}, Landroidx/media3/ui/PlayerControlView;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    iput-object v2, v9, Landroidx/media3/ui/PlayerControlView;->playPauseButton:Landroid/widget/ImageView;

    .line 653
    iget-object v2, v9, Landroidx/media3/ui/PlayerControlView;->playPauseButton:Landroid/widget/ImageView;

    if-eqz v2, :cond_8

    .line 654
    iget-object v2, v9, Landroidx/media3/ui/PlayerControlView;->playPauseButton:Landroid/widget/ImageView;

    iget-object v3, v9, Landroidx/media3/ui/PlayerControlView;->componentListener:Landroidx/media3/ui/PlayerControlView$ComponentListener;

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 656
    :cond_8
    sget v2, Landroidx/media3/ui/R$id;->exo_prev:I

    invoke-virtual {v9, v2}, Landroidx/media3/ui/PlayerControlView;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    iput-object v2, v9, Landroidx/media3/ui/PlayerControlView;->previousButton:Landroid/widget/ImageView;

    .line 657
    iget-object v2, v9, Landroidx/media3/ui/PlayerControlView;->previousButton:Landroid/widget/ImageView;

    if-eqz v2, :cond_9

    .line 658
    iget-object v2, v9, Landroidx/media3/ui/PlayerControlView;->previousButton:Landroid/widget/ImageView;

    iget-object v3, v9, Landroidx/media3/ui/PlayerControlView;->resources:Landroid/content/res/Resources;

    move-object/from16 v5, p1

    move/from16 v7, v31

    .end local v31    # "previousDrawableResId":I
    .local v7, "previousDrawableResId":I
    invoke-static {v5, v3, v7}, Landroidx/media3/common/util/Util;->getDrawable(Landroid/content/Context;Landroid/content/res/Resources;I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 659
    iget-object v2, v9, Landroidx/media3/ui/PlayerControlView;->previousButton:Landroid/widget/ImageView;

    iget-object v3, v9, Landroidx/media3/ui/PlayerControlView;->componentListener:Landroidx/media3/ui/PlayerControlView$ComponentListener;

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_3

    .line 657
    .end local v7    # "previousDrawableResId":I
    .restart local v31    # "previousDrawableResId":I
    :cond_9
    move-object/from16 v5, p1

    move/from16 v7, v31

    .line 661
    .end local v31    # "previousDrawableResId":I
    .restart local v7    # "previousDrawableResId":I
    :goto_3
    sget v2, Landroidx/media3/ui/R$id;->exo_next:I

    invoke-virtual {v9, v2}, Landroidx/media3/ui/PlayerControlView;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    iput-object v2, v9, Landroidx/media3/ui/PlayerControlView;->nextButton:Landroid/widget/ImageView;

    .line 662
    iget-object v2, v9, Landroidx/media3/ui/PlayerControlView;->nextButton:Landroid/widget/ImageView;

    if-eqz v2, :cond_a

    .line 663
    iget-object v2, v9, Landroidx/media3/ui/PlayerControlView;->nextButton:Landroid/widget/ImageView;

    iget-object v3, v9, Landroidx/media3/ui/PlayerControlView;->resources:Landroid/content/res/Resources;

    move/from16 v6, v44

    .end local v44    # "nextDrawableResId":I
    .local v6, "nextDrawableResId":I
    invoke-static {v5, v3, v6}, Landroidx/media3/common/util/Util;->getDrawable(Landroid/content/Context;Landroid/content/res/Resources;I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 664
    iget-object v2, v9, Landroidx/media3/ui/PlayerControlView;->nextButton:Landroid/widget/ImageView;

    iget-object v3, v9, Landroidx/media3/ui/PlayerControlView;->componentListener:Landroidx/media3/ui/PlayerControlView$ComponentListener;

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_4

    .line 662
    .end local v6    # "nextDrawableResId":I
    .restart local v44    # "nextDrawableResId":I
    :cond_a
    move/from16 v6, v44

    .line 666
    .end local v44    # "nextDrawableResId":I
    .restart local v6    # "nextDrawableResId":I
    :goto_4
    sget v2, Landroidx/media3/ui/R$font;->roboto_medium_numbers:I

    invoke-static {v5, v2}, Landroidx/core/content/res/ResourcesCompat;->getFont(Landroid/content/Context;I)Landroid/graphics/Typeface;

    move-result-object v2

    .line 667
    .local v2, "typeface":Landroid/graphics/Typeface;
    sget v3, Landroidx/media3/ui/R$id;->exo_rew:I

    invoke-virtual {v9, v3}, Landroidx/media3/ui/PlayerControlView;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ImageView;

    .line 668
    .local v3, "rewButton":Landroid/widget/ImageView;
    move-object/from16 v16, v4

    .end local v4    # "timeBarPlaceholder":Landroid/view/View;
    .local v16, "timeBarPlaceholder":Landroid/view/View;
    sget v4, Landroidx/media3/ui/R$id;->exo_rew_with_amount:I

    invoke-virtual {v9, v4}, Landroidx/media3/ui/PlayerControlView;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    .line 669
    .local v4, "rewButtonWithAmount":Landroid/widget/TextView;
    if-eqz v3, :cond_b

    .line 671
    move/from16 v44, v6

    .end local v6    # "nextDrawableResId":I
    .restart local v44    # "nextDrawableResId":I
    iget-object v6, v9, Landroidx/media3/ui/PlayerControlView;->resources:Landroid/content/res/Resources;

    move/from16 v19, v7

    move/from16 v7, v37

    .end local v37    # "rewindDrawableResId":I
    .local v7, "rewindDrawableResId":I
    .local v19, "previousDrawableResId":I
    invoke-static {v5, v6, v7}, Landroidx/media3/common/util/Util;->getDrawable(Landroid/content/Context;Landroid/content/res/Resources;I)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 672
    iput-object v3, v9, Landroidx/media3/ui/PlayerControlView;->rewindButton:Landroid/view/View;

    .line 673
    const/4 v6, 0x0

    iput-object v6, v9, Landroidx/media3/ui/PlayerControlView;->rewindButtonTextView:Landroid/widget/TextView;

    goto :goto_5

    .line 674
    .end local v19    # "previousDrawableResId":I
    .end local v44    # "nextDrawableResId":I
    .restart local v6    # "nextDrawableResId":I
    .local v7, "previousDrawableResId":I
    .restart local v37    # "rewindDrawableResId":I
    :cond_b
    move/from16 v44, v6

    move/from16 v19, v7

    move/from16 v7, v37

    .end local v6    # "nextDrawableResId":I
    .end local v37    # "rewindDrawableResId":I
    .local v7, "rewindDrawableResId":I
    .restart local v19    # "previousDrawableResId":I
    .restart local v44    # "nextDrawableResId":I
    if-eqz v4, :cond_c

    .line 676
    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 677
    iput-object v4, v9, Landroidx/media3/ui/PlayerControlView;->rewindButtonTextView:Landroid/widget/TextView;

    .line 678
    iget-object v6, v9, Landroidx/media3/ui/PlayerControlView;->rewindButtonTextView:Landroid/widget/TextView;

    iput-object v6, v9, Landroidx/media3/ui/PlayerControlView;->rewindButton:Landroid/view/View;

    goto :goto_5

    .line 680
    :cond_c
    const/4 v6, 0x0

    iput-object v6, v9, Landroidx/media3/ui/PlayerControlView;->rewindButtonTextView:Landroid/widget/TextView;

    .line 681
    iput-object v6, v9, Landroidx/media3/ui/PlayerControlView;->rewindButton:Landroid/view/View;

    .line 683
    :goto_5
    iget-object v6, v9, Landroidx/media3/ui/PlayerControlView;->rewindButton:Landroid/view/View;

    if-eqz v6, :cond_d

    .line 684
    iget-object v6, v9, Landroidx/media3/ui/PlayerControlView;->rewindButton:Landroid/view/View;

    move-object/from16 v20, v3

    .end local v3    # "rewButton":Landroid/widget/ImageView;
    .local v20, "rewButton":Landroid/widget/ImageView;
    iget-object v3, v9, Landroidx/media3/ui/PlayerControlView;->componentListener:Landroidx/media3/ui/PlayerControlView$ComponentListener;

    invoke-virtual {v6, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_6

    .line 683
    .end local v20    # "rewButton":Landroid/widget/ImageView;
    .restart local v3    # "rewButton":Landroid/widget/ImageView;
    :cond_d
    move-object/from16 v20, v3

    .line 686
    .end local v3    # "rewButton":Landroid/widget/ImageView;
    .restart local v20    # "rewButton":Landroid/widget/ImageView;
    :goto_6
    sget v3, Landroidx/media3/ui/R$id;->exo_ffwd:I

    invoke-virtual {v9, v3}, Landroidx/media3/ui/PlayerControlView;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ImageView;

    .line 687
    .local v3, "ffwdButton":Landroid/widget/ImageView;
    sget v6, Landroidx/media3/ui/R$id;->exo_ffwd_with_amount:I

    invoke-virtual {v9, v6}, Landroidx/media3/ui/PlayerControlView;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    .line 688
    .local v6, "ffwdButtonWithAmount":Landroid/widget/TextView;
    if-eqz v3, :cond_e

    .line 690
    move-object/from16 v21, v4

    .end local v4    # "rewButtonWithAmount":Landroid/widget/TextView;
    .local v21, "rewButtonWithAmount":Landroid/widget/TextView;
    iget-object v4, v9, Landroidx/media3/ui/PlayerControlView;->resources:Landroid/content/res/Resources;

    move/from16 v22, v7

    move/from16 v7, v43

    .end local v43    # "fastForwardDrawableResId":I
    .local v7, "fastForwardDrawableResId":I
    .local v22, "rewindDrawableResId":I
    invoke-static {v5, v4, v7}, Landroidx/media3/common/util/Util;->getDrawable(Landroid/content/Context;Landroid/content/res/Resources;I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 691
    iput-object v3, v9, Landroidx/media3/ui/PlayerControlView;->fastForwardButton:Landroid/view/View;

    .line 692
    const/4 v4, 0x0

    iput-object v4, v9, Landroidx/media3/ui/PlayerControlView;->fastForwardButtonTextView:Landroid/widget/TextView;

    goto :goto_7

    .line 693
    .end local v21    # "rewButtonWithAmount":Landroid/widget/TextView;
    .end local v22    # "rewindDrawableResId":I
    .restart local v4    # "rewButtonWithAmount":Landroid/widget/TextView;
    .local v7, "rewindDrawableResId":I
    .restart local v43    # "fastForwardDrawableResId":I
    :cond_e
    move-object/from16 v21, v4

    move/from16 v22, v7

    move/from16 v7, v43

    .end local v4    # "rewButtonWithAmount":Landroid/widget/TextView;
    .end local v43    # "fastForwardDrawableResId":I
    .local v7, "fastForwardDrawableResId":I
    .restart local v21    # "rewButtonWithAmount":Landroid/widget/TextView;
    .restart local v22    # "rewindDrawableResId":I
    if-eqz v6, :cond_f

    .line 695
    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 696
    iput-object v6, v9, Landroidx/media3/ui/PlayerControlView;->fastForwardButtonTextView:Landroid/widget/TextView;

    .line 697
    iget-object v4, v9, Landroidx/media3/ui/PlayerControlView;->fastForwardButtonTextView:Landroid/widget/TextView;

    iput-object v4, v9, Landroidx/media3/ui/PlayerControlView;->fastForwardButton:Landroid/view/View;

    goto :goto_7

    .line 699
    :cond_f
    const/4 v4, 0x0

    iput-object v4, v9, Landroidx/media3/ui/PlayerControlView;->fastForwardButtonTextView:Landroid/widget/TextView;

    .line 700
    iput-object v4, v9, Landroidx/media3/ui/PlayerControlView;->fastForwardButton:Landroid/view/View;

    .line 702
    :goto_7
    iget-object v4, v9, Landroidx/media3/ui/PlayerControlView;->fastForwardButton:Landroid/view/View;

    if-eqz v4, :cond_10

    .line 703
    iget-object v4, v9, Landroidx/media3/ui/PlayerControlView;->fastForwardButton:Landroid/view/View;

    move-object/from16 v23, v2

    .end local v2    # "typeface":Landroid/graphics/Typeface;
    .local v23, "typeface":Landroid/graphics/Typeface;
    iget-object v2, v9, Landroidx/media3/ui/PlayerControlView;->componentListener:Landroidx/media3/ui/PlayerControlView$ComponentListener;

    invoke-virtual {v4, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_8

    .line 702
    .end local v23    # "typeface":Landroid/graphics/Typeface;
    .restart local v2    # "typeface":Landroid/graphics/Typeface;
    :cond_10
    move-object/from16 v23, v2

    .line 705
    .end local v2    # "typeface":Landroid/graphics/Typeface;
    .restart local v23    # "typeface":Landroid/graphics/Typeface;
    :goto_8
    sget v2, Landroidx/media3/ui/R$id;->exo_repeat_toggle:I

    invoke-virtual {v9, v2}, Landroidx/media3/ui/PlayerControlView;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    iput-object v2, v9, Landroidx/media3/ui/PlayerControlView;->repeatToggleButton:Landroid/widget/ImageView;

    .line 706
    iget-object v2, v9, Landroidx/media3/ui/PlayerControlView;->repeatToggleButton:Landroid/widget/ImageView;

    if-eqz v2, :cond_11

    .line 707
    iget-object v2, v9, Landroidx/media3/ui/PlayerControlView;->repeatToggleButton:Landroid/widget/ImageView;

    iget-object v4, v9, Landroidx/media3/ui/PlayerControlView;->componentListener:Landroidx/media3/ui/PlayerControlView$ComponentListener;

    invoke-virtual {v2, v4}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 709
    :cond_11
    sget v2, Landroidx/media3/ui/R$id;->exo_shuffle:I

    invoke-virtual {v9, v2}, Landroidx/media3/ui/PlayerControlView;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    iput-object v2, v9, Landroidx/media3/ui/PlayerControlView;->shuffleButton:Landroid/widget/ImageView;

    .line 710
    iget-object v2, v9, Landroidx/media3/ui/PlayerControlView;->shuffleButton:Landroid/widget/ImageView;

    if-eqz v2, :cond_12

    .line 711
    iget-object v2, v9, Landroidx/media3/ui/PlayerControlView;->shuffleButton:Landroid/widget/ImageView;

    iget-object v4, v9, Landroidx/media3/ui/PlayerControlView;->componentListener:Landroidx/media3/ui/PlayerControlView$ComponentListener;

    invoke-virtual {v2, v4}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 714
    :cond_12
    iget-object v2, v9, Landroidx/media3/ui/PlayerControlView;->resources:Landroid/content/res/Resources;

    sget v4, Landroidx/media3/ui/R$integer;->exo_media_button_opacity_percentage_enabled:I

    .line 715
    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v2

    int-to-float v2, v2

    const/high16 v4, 0x42c80000    # 100.0f

    div-float/2addr v2, v4

    iput v2, v9, Landroidx/media3/ui/PlayerControlView;->buttonAlphaEnabled:F

    .line 716
    iget-object v2, v9, Landroidx/media3/ui/PlayerControlView;->resources:Landroid/content/res/Resources;

    sget v4, Landroidx/media3/ui/R$integer;->exo_media_button_opacity_percentage_disabled:I

    .line 717
    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v2

    int-to-float v2, v2

    const/high16 v4, 0x42c80000    # 100.0f

    div-float/2addr v2, v4

    iput v2, v9, Landroidx/media3/ui/PlayerControlView;->buttonAlphaDisabled:F

    .line 719
    sget v2, Landroidx/media3/ui/R$id;->exo_vr:I

    invoke-virtual {v9, v2}, Landroidx/media3/ui/PlayerControlView;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    iput-object v2, v9, Landroidx/media3/ui/PlayerControlView;->vrButton:Landroid/widget/ImageView;

    .line 720
    iget-object v2, v9, Landroidx/media3/ui/PlayerControlView;->vrButton:Landroid/widget/ImageView;

    if-eqz v2, :cond_13

    .line 721
    iget-object v2, v9, Landroidx/media3/ui/PlayerControlView;->vrButton:Landroid/widget/ImageView;

    iget-object v4, v9, Landroidx/media3/ui/PlayerControlView;->resources:Landroid/content/res/Resources;

    move-object/from16 v24, v3

    move/from16 v3, v32

    .end local v32    # "vrDrawableResId":I
    .local v3, "vrDrawableResId":I
    .local v24, "ffwdButton":Landroid/widget/ImageView;
    invoke-static {v5, v4, v3}, Landroidx/media3/common/util/Util;->getDrawable(Landroid/content/Context;Landroid/content/res/Resources;I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 722
    iget-object v2, v9, Landroidx/media3/ui/PlayerControlView;->vrButton:Landroid/widget/ImageView;

    const/4 v4, 0x0

    invoke-direct {v9, v4, v2}, Landroidx/media3/ui/PlayerControlView;->updateButton(ZLandroid/view/View;)V

    goto :goto_9

    .line 720
    .end local v24    # "ffwdButton":Landroid/widget/ImageView;
    .local v3, "ffwdButton":Landroid/widget/ImageView;
    .restart local v32    # "vrDrawableResId":I
    :cond_13
    move-object/from16 v24, v3

    move/from16 v3, v32

    .line 725
    .end local v32    # "vrDrawableResId":I
    .local v3, "vrDrawableResId":I
    .restart local v24    # "ffwdButton":Landroid/widget/ImageView;
    :goto_9
    new-instance v2, Landroidx/media3/ui/PlayerControlViewLayoutManager;

    invoke-direct {v2, v9}, Landroidx/media3/ui/PlayerControlViewLayoutManager;-><init>(Landroidx/media3/ui/PlayerControlView;)V

    iput-object v2, v9, Landroidx/media3/ui/PlayerControlView;->controlViewLayoutManager:Landroidx/media3/ui/PlayerControlViewLayoutManager;

    .line 726
    iget-object v2, v9, Landroidx/media3/ui/PlayerControlView;->controlViewLayoutManager:Landroidx/media3/ui/PlayerControlViewLayoutManager;

    invoke-virtual {v2, v1}, Landroidx/media3/ui/PlayerControlViewLayoutManager;->setAnimationEnabled(Z)V

    .line 728
    const/4 v2, 0x2

    new-array v4, v2, [Ljava/lang/String;

    .line 729
    .local v4, "settingTexts":[Ljava/lang/String;
    new-array v2, v2, [Landroid/graphics/drawable/Drawable;

    .line 730
    .local v2, "settingIcons":[Landroid/graphics/drawable/Drawable;
    move/from16 v25, v1

    .end local v1    # "animationEnabled":Z
    .local v25, "animationEnabled":Z
    iget-object v1, v9, Landroidx/media3/ui/PlayerControlView;->resources:Landroid/content/res/Resources;

    move/from16 v26, v3

    .end local v3    # "vrDrawableResId":I
    .local v26, "vrDrawableResId":I
    sget v3, Landroidx/media3/ui/R$string;->exo_controls_playback_speed:I

    .line 731
    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x0

    aput-object v1, v4, v3

    .line 732
    iget-object v1, v9, Landroidx/media3/ui/PlayerControlView;->resources:Landroid/content/res/Resources;

    sget v3, Landroidx/media3/ui/R$drawable;->exo_styled_controls_speed:I

    .line 733
    invoke-static {v5, v1, v3}, Landroidx/media3/common/util/Util;->getDrawable(Landroid/content/Context;Landroid/content/res/Resources;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    const/4 v3, 0x0

    aput-object v1, v2, v3

    .line 734
    iget-object v1, v9, Landroidx/media3/ui/PlayerControlView;->resources:Landroid/content/res/Resources;

    sget v3, Landroidx/media3/ui/R$string;->exo_track_selection_title_audio:I

    .line 735
    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x1

    aput-object v1, v4, v3

    .line 736
    iget-object v1, v9, Landroidx/media3/ui/PlayerControlView;->resources:Landroid/content/res/Resources;

    sget v3, Landroidx/media3/ui/R$drawable;->exo_styled_controls_audiotrack:I

    .line 737
    invoke-static {v5, v1, v3}, Landroidx/media3/common/util/Util;->getDrawable(Landroid/content/Context;Landroid/content/res/Resources;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    const/4 v3, 0x1

    aput-object v1, v2, v3

    .line 738
    new-instance v1, Landroidx/media3/ui/PlayerControlView$SettingsAdapter;

    invoke-direct {v1, v9, v4, v2}, Landroidx/media3/ui/PlayerControlView$SettingsAdapter;-><init>(Landroidx/media3/ui/PlayerControlView;[Ljava/lang/String;[Landroid/graphics/drawable/Drawable;)V

    iput-object v1, v9, Landroidx/media3/ui/PlayerControlView;->settingsAdapter:Landroidx/media3/ui/PlayerControlView$SettingsAdapter;

    .line 739
    iget-object v1, v9, Landroidx/media3/ui/PlayerControlView;->resources:Landroid/content/res/Resources;

    sget v3, Landroidx/media3/ui/R$dimen;->exo_settings_offset:I

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    iput v1, v9, Landroidx/media3/ui/PlayerControlView;->settingsWindowMargin:I

    .line 740
    nop

    .line 742
    invoke-static/range {p1 .. p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    sget v3, Landroidx/media3/ui/R$layout;->exo_styled_settings_list:I

    .line 743
    move-object/from16 v27, v2

    const/4 v2, 0x0

    .end local v2    # "settingIcons":[Landroid/graphics/drawable/Drawable;
    .local v27, "settingIcons":[Landroid/graphics/drawable/Drawable;
    invoke-virtual {v1, v3, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroidx/recyclerview/widget/RecyclerView;

    iput-object v1, v9, Landroidx/media3/ui/PlayerControlView;->settingsView:Landroidx/recyclerview/widget/RecyclerView;

    .line 744
    iget-object v1, v9, Landroidx/media3/ui/PlayerControlView;->settingsView:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v2, v9, Landroidx/media3/ui/PlayerControlView;->settingsAdapter:Landroidx/media3/ui/PlayerControlView$SettingsAdapter;

    invoke-virtual {v1, v2}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 745
    iget-object v1, v9, Landroidx/media3/ui/PlayerControlView;->settingsView:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v2, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual/range {p0 .. p0}, Landroidx/media3/ui/PlayerControlView;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v2}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 746
    new-instance v1, Landroid/widget/PopupWindow;

    iget-object v2, v9, Landroidx/media3/ui/PlayerControlView;->settingsView:Landroidx/recyclerview/widget/RecyclerView;

    const/4 v3, -0x2

    move-object/from16 v28, v4

    const/4 v4, 0x1

    .end local v4    # "settingTexts":[Ljava/lang/String;
    .local v28, "settingTexts":[Ljava/lang/String;
    invoke-direct {v1, v2, v3, v3, v4}, Landroid/widget/PopupWindow;-><init>(Landroid/view/View;IIZ)V

    iput-object v1, v9, Landroidx/media3/ui/PlayerControlView;->settingsWindow:Landroid/widget/PopupWindow;

    .line 748
    sget v1, Landroidx/media3/common/util/Util;->SDK_INT:I

    const/16 v2, 0x17

    if-ge v1, v2, :cond_14

    .line 751
    iget-object v1, v9, Landroidx/media3/ui/PlayerControlView;->settingsWindow:Landroid/widget/PopupWindow;

    new-instance v2, Landroid/graphics/drawable/ColorDrawable;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v1, v2}, Landroid/widget/PopupWindow;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_a

    .line 748
    :cond_14
    const/4 v3, 0x0

    .line 753
    :goto_a
    iget-object v1, v9, Landroidx/media3/ui/PlayerControlView;->settingsWindow:Landroid/widget/PopupWindow;

    iget-object v2, v9, Landroidx/media3/ui/PlayerControlView;->componentListener:Landroidx/media3/ui/PlayerControlView$ComponentListener;

    invoke-virtual {v1, v2}, Landroid/widget/PopupWindow;->setOnDismissListener(Landroid/widget/PopupWindow$OnDismissListener;)V

    .line 754
    const/4 v1, 0x1

    iput-boolean v1, v9, Landroidx/media3/ui/PlayerControlView;->needToHideBars:Z

    .line 756
    new-instance v1, Landroidx/media3/ui/DefaultTrackNameProvider;

    invoke-virtual/range {p0 .. p0}, Landroidx/media3/ui/PlayerControlView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-direct {v1, v2}, Landroidx/media3/ui/DefaultTrackNameProvider;-><init>(Landroid/content/res/Resources;)V

    iput-object v1, v9, Landroidx/media3/ui/PlayerControlView;->trackNameProvider:Landroidx/media3/ui/TrackNameProvider;

    .line 757
    iget-object v1, v9, Landroidx/media3/ui/PlayerControlView;->resources:Landroid/content/res/Resources;

    move/from16 v2, v35

    .end local v35    # "subtitleOnDrawableResId":I
    .local v2, "subtitleOnDrawableResId":I
    invoke-static {v5, v1, v2}, Landroidx/media3/common/util/Util;->getDrawable(Landroid/content/Context;Landroid/content/res/Resources;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    iput-object v1, v9, Landroidx/media3/ui/PlayerControlView;->subtitleOnButtonDrawable:Landroid/graphics/drawable/Drawable;

    .line 758
    iget-object v1, v9, Landroidx/media3/ui/PlayerControlView;->resources:Landroid/content/res/Resources;

    move/from16 v4, v36

    .end local v36    # "subtitleOffDrawableResId":I
    .local v4, "subtitleOffDrawableResId":I
    invoke-static {v5, v1, v4}, Landroidx/media3/common/util/Util;->getDrawable(Landroid/content/Context;Landroid/content/res/Resources;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    iput-object v1, v9, Landroidx/media3/ui/PlayerControlView;->subtitleOffButtonDrawable:Landroid/graphics/drawable/Drawable;

    .line 759
    iget-object v1, v9, Landroidx/media3/ui/PlayerControlView;->resources:Landroid/content/res/Resources;

    sget v3, Landroidx/media3/ui/R$string;->exo_controls_cc_enabled_description:I

    .line 760
    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v9, Landroidx/media3/ui/PlayerControlView;->subtitleOnContentDescription:Ljava/lang/String;

    .line 761
    iget-object v1, v9, Landroidx/media3/ui/PlayerControlView;->resources:Landroid/content/res/Resources;

    sget v3, Landroidx/media3/ui/R$string;->exo_controls_cc_disabled_description:I

    .line 762
    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v9, Landroidx/media3/ui/PlayerControlView;->subtitleOffContentDescription:Ljava/lang/String;

    .line 763
    new-instance v1, Landroidx/media3/ui/PlayerControlView$TextTrackSelectionAdapter;

    const/4 v3, 0x0

    invoke-direct {v1, v9, v3}, Landroidx/media3/ui/PlayerControlView$TextTrackSelectionAdapter;-><init>(Landroidx/media3/ui/PlayerControlView;Landroidx/media3/ui/PlayerControlView$1;)V

    iput-object v1, v9, Landroidx/media3/ui/PlayerControlView;->textTrackSelectionAdapter:Landroidx/media3/ui/PlayerControlView$TextTrackSelectionAdapter;

    .line 764
    new-instance v1, Landroidx/media3/ui/PlayerControlView$AudioTrackSelectionAdapter;

    invoke-direct {v1, v9, v3}, Landroidx/media3/ui/PlayerControlView$AudioTrackSelectionAdapter;-><init>(Landroidx/media3/ui/PlayerControlView;Landroidx/media3/ui/PlayerControlView$1;)V

    iput-object v1, v9, Landroidx/media3/ui/PlayerControlView;->audioTrackSelectionAdapter:Landroidx/media3/ui/PlayerControlView$AudioTrackSelectionAdapter;

    .line 765
    new-instance v1, Landroidx/media3/ui/PlayerControlView$PlaybackSpeedAdapter;

    iget-object v3, v9, Landroidx/media3/ui/PlayerControlView;->resources:Landroid/content/res/Resources;

    move/from16 v18, v2

    .end local v2    # "subtitleOnDrawableResId":I
    .restart local v18    # "subtitleOnDrawableResId":I
    sget v2, Landroidx/media3/ui/R$array;->exo_controls_playback_speeds:I

    .line 767
    invoke-virtual {v3, v2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v2

    sget-object v3, Landroidx/media3/ui/PlayerControlView;->PLAYBACK_SPEEDS:[F

    invoke-direct {v1, v9, v2, v3}, Landroidx/media3/ui/PlayerControlView$PlaybackSpeedAdapter;-><init>(Landroidx/media3/ui/PlayerControlView;[Ljava/lang/String;[F)V

    iput-object v1, v9, Landroidx/media3/ui/PlayerControlView;->playbackSpeedAdapter:Landroidx/media3/ui/PlayerControlView$PlaybackSpeedAdapter;

    .line 769
    iget-object v1, v9, Landroidx/media3/ui/PlayerControlView;->resources:Landroid/content/res/Resources;

    move/from16 v3, v45

    .end local v45    # "playDrawableResId":I
    .local v3, "playDrawableResId":I
    invoke-static {v5, v1, v3}, Landroidx/media3/common/util/Util;->getDrawable(Landroid/content/Context;Landroid/content/res/Resources;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    iput-object v1, v9, Landroidx/media3/ui/PlayerControlView;->playButtonDrawable:Landroid/graphics/drawable/Drawable;

    .line 770
    iget-object v1, v9, Landroidx/media3/ui/PlayerControlView;->resources:Landroid/content/res/Resources;

    invoke-static {v5, v1, v8}, Landroidx/media3/common/util/Util;->getDrawable(Landroid/content/Context;Landroid/content/res/Resources;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    iput-object v1, v9, Landroidx/media3/ui/PlayerControlView;->pauseButtonDrawable:Landroid/graphics/drawable/Drawable;

    .line 771
    iget-object v1, v9, Landroidx/media3/ui/PlayerControlView;->resources:Landroid/content/res/Resources;

    move/from16 v2, v38

    .end local v38    # "fullscreenExitDrawableResId":I
    .local v2, "fullscreenExitDrawableResId":I
    invoke-static {v5, v1, v2}, Landroidx/media3/common/util/Util;->getDrawable(Landroid/content/Context;Landroid/content/res/Resources;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    iput-object v1, v9, Landroidx/media3/ui/PlayerControlView;->fullscreenExitDrawable:Landroid/graphics/drawable/Drawable;

    .line 772
    iget-object v1, v9, Landroidx/media3/ui/PlayerControlView;->resources:Landroid/content/res/Resources;

    move/from16 v30, v2

    move/from16 v2, v39

    .end local v39    # "fullscreenEnterDrawableResId":I
    .local v2, "fullscreenEnterDrawableResId":I
    .local v30, "fullscreenExitDrawableResId":I
    invoke-static {v5, v1, v2}, Landroidx/media3/common/util/Util;->getDrawable(Landroid/content/Context;Landroid/content/res/Resources;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    iput-object v1, v9, Landroidx/media3/ui/PlayerControlView;->fullscreenEnterDrawable:Landroid/graphics/drawable/Drawable;

    .line 773
    iget-object v1, v9, Landroidx/media3/ui/PlayerControlView;->resources:Landroid/content/res/Resources;

    move/from16 v31, v2

    move/from16 v2, v40

    .end local v40    # "repeatOffDrawableResId":I
    .local v2, "repeatOffDrawableResId":I
    .local v31, "fullscreenEnterDrawableResId":I
    invoke-static {v5, v1, v2}, Landroidx/media3/common/util/Util;->getDrawable(Landroid/content/Context;Landroid/content/res/Resources;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    iput-object v1, v9, Landroidx/media3/ui/PlayerControlView;->repeatOffButtonDrawable:Landroid/graphics/drawable/Drawable;

    .line 774
    iget-object v1, v9, Landroidx/media3/ui/PlayerControlView;->resources:Landroid/content/res/Resources;

    move/from16 v32, v2

    move/from16 v2, v41

    .end local v41    # "repeatOneDrawableResId":I
    .local v2, "repeatOneDrawableResId":I
    .local v32, "repeatOffDrawableResId":I
    invoke-static {v5, v1, v2}, Landroidx/media3/common/util/Util;->getDrawable(Landroid/content/Context;Landroid/content/res/Resources;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    iput-object v1, v9, Landroidx/media3/ui/PlayerControlView;->repeatOneButtonDrawable:Landroid/graphics/drawable/Drawable;

    .line 775
    iget-object v1, v9, Landroidx/media3/ui/PlayerControlView;->resources:Landroid/content/res/Resources;

    move/from16 v35, v2

    move/from16 v2, v42

    .end local v42    # "repeatAllDrawableResId":I
    .local v2, "repeatAllDrawableResId":I
    .local v35, "repeatOneDrawableResId":I
    invoke-static {v5, v1, v2}, Landroidx/media3/common/util/Util;->getDrawable(Landroid/content/Context;Landroid/content/res/Resources;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    iput-object v1, v9, Landroidx/media3/ui/PlayerControlView;->repeatAllButtonDrawable:Landroid/graphics/drawable/Drawable;

    .line 776
    iget-object v1, v9, Landroidx/media3/ui/PlayerControlView;->resources:Landroid/content/res/Resources;

    move/from16 v36, v2

    move/from16 v2, v33

    .end local v33    # "shuffleOnDrawableResId":I
    .local v2, "shuffleOnDrawableResId":I
    .local v36, "repeatAllDrawableResId":I
    invoke-static {v5, v1, v2}, Landroidx/media3/common/util/Util;->getDrawable(Landroid/content/Context;Landroid/content/res/Resources;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    iput-object v1, v9, Landroidx/media3/ui/PlayerControlView;->shuffleOnButtonDrawable:Landroid/graphics/drawable/Drawable;

    .line 777
    iget-object v1, v9, Landroidx/media3/ui/PlayerControlView;->resources:Landroid/content/res/Resources;

    move/from16 v2, v34

    .end local v34    # "shuffleOffDrawableResId":I
    .local v2, "shuffleOffDrawableResId":I
    .restart local v33    # "shuffleOnDrawableResId":I
    invoke-static {v5, v1, v2}, Landroidx/media3/common/util/Util;->getDrawable(Landroid/content/Context;Landroid/content/res/Resources;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    iput-object v1, v9, Landroidx/media3/ui/PlayerControlView;->shuffleOffButtonDrawable:Landroid/graphics/drawable/Drawable;

    .line 778
    iget-object v1, v9, Landroidx/media3/ui/PlayerControlView;->resources:Landroid/content/res/Resources;

    .end local v2    # "shuffleOffDrawableResId":I
    .restart local v34    # "shuffleOffDrawableResId":I
    sget v2, Landroidx/media3/ui/R$string;->exo_controls_fullscreen_exit_description:I

    .line 779
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v9, Landroidx/media3/ui/PlayerControlView;->fullscreenExitContentDescription:Ljava/lang/String;

    .line 780
    iget-object v1, v9, Landroidx/media3/ui/PlayerControlView;->resources:Landroid/content/res/Resources;

    sget v2, Landroidx/media3/ui/R$string;->exo_controls_fullscreen_enter_description:I

    .line 781
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v9, Landroidx/media3/ui/PlayerControlView;->fullscreenEnterContentDescription:Ljava/lang/String;

    .line 782
    iget-object v1, v9, Landroidx/media3/ui/PlayerControlView;->resources:Landroid/content/res/Resources;

    sget v2, Landroidx/media3/ui/R$string;->exo_controls_repeat_off_description:I

    .line 783
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v9, Landroidx/media3/ui/PlayerControlView;->repeatOffButtonContentDescription:Ljava/lang/String;

    .line 784
    iget-object v1, v9, Landroidx/media3/ui/PlayerControlView;->resources:Landroid/content/res/Resources;

    sget v2, Landroidx/media3/ui/R$string;->exo_controls_repeat_one_description:I

    .line 785
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v9, Landroidx/media3/ui/PlayerControlView;->repeatOneButtonContentDescription:Ljava/lang/String;

    .line 786
    iget-object v1, v9, Landroidx/media3/ui/PlayerControlView;->resources:Landroid/content/res/Resources;

    sget v2, Landroidx/media3/ui/R$string;->exo_controls_repeat_all_description:I

    .line 787
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v9, Landroidx/media3/ui/PlayerControlView;->repeatAllButtonContentDescription:Ljava/lang/String;

    .line 788
    iget-object v1, v9, Landroidx/media3/ui/PlayerControlView;->resources:Landroid/content/res/Resources;

    sget v2, Landroidx/media3/ui/R$string;->exo_controls_shuffle_on_description:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v9, Landroidx/media3/ui/PlayerControlView;->shuffleOnContentDescription:Ljava/lang/String;

    .line 789
    iget-object v1, v9, Landroidx/media3/ui/PlayerControlView;->resources:Landroid/content/res/Resources;

    sget v2, Landroidx/media3/ui/R$string;->exo_controls_shuffle_off_description:I

    .line 790
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v9, Landroidx/media3/ui/PlayerControlView;->shuffleOffContentDescription:Ljava/lang/String;

    .line 793
    sget v1, Landroidx/media3/ui/R$id;->exo_bottom_bar:I

    invoke-virtual {v9, v1}, Landroidx/media3/ui/PlayerControlView;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    .line 794
    .local v1, "bottomBar":Landroid/view/ViewGroup;
    iget-object v2, v9, Landroidx/media3/ui/PlayerControlView;->controlViewLayoutManager:Landroidx/media3/ui/PlayerControlViewLayoutManager;

    const/4 v3, 0x1

    .end local v3    # "playDrawableResId":I
    .restart local v45    # "playDrawableResId":I
    invoke-virtual {v2, v1, v3}, Landroidx/media3/ui/PlayerControlViewLayoutManager;->setShowButton(Landroid/view/View;Z)V

    .line 795
    iget-object v2, v9, Landroidx/media3/ui/PlayerControlView;->controlViewLayoutManager:Landroidx/media3/ui/PlayerControlViewLayoutManager;

    iget-object v3, v9, Landroidx/media3/ui/PlayerControlView;->fastForwardButton:Landroid/view/View;

    invoke-virtual {v2, v3, v10}, Landroidx/media3/ui/PlayerControlViewLayoutManager;->setShowButton(Landroid/view/View;Z)V

    .line 796
    iget-object v2, v9, Landroidx/media3/ui/PlayerControlView;->controlViewLayoutManager:Landroidx/media3/ui/PlayerControlViewLayoutManager;

    iget-object v3, v9, Landroidx/media3/ui/PlayerControlView;->rewindButton:Landroid/view/View;

    invoke-virtual {v2, v3, v0}, Landroidx/media3/ui/PlayerControlViewLayoutManager;->setShowButton(Landroid/view/View;Z)V

    .line 797
    iget-object v2, v9, Landroidx/media3/ui/PlayerControlView;->controlViewLayoutManager:Landroidx/media3/ui/PlayerControlViewLayoutManager;

    iget-object v3, v9, Landroidx/media3/ui/PlayerControlView;->previousButton:Landroid/widget/ImageView;

    invoke-virtual {v2, v3, v11}, Landroidx/media3/ui/PlayerControlViewLayoutManager;->setShowButton(Landroid/view/View;Z)V

    .line 798
    iget-object v2, v9, Landroidx/media3/ui/PlayerControlView;->controlViewLayoutManager:Landroidx/media3/ui/PlayerControlViewLayoutManager;

    iget-object v3, v9, Landroidx/media3/ui/PlayerControlView;->nextButton:Landroid/widget/ImageView;

    invoke-virtual {v2, v3, v12}, Landroidx/media3/ui/PlayerControlViewLayoutManager;->setShowButton(Landroid/view/View;Z)V

    .line 799
    iget-object v2, v9, Landroidx/media3/ui/PlayerControlView;->controlViewLayoutManager:Landroidx/media3/ui/PlayerControlViewLayoutManager;

    iget-object v3, v9, Landroidx/media3/ui/PlayerControlView;->shuffleButton:Landroid/widget/ImageView;

    invoke-virtual {v2, v3, v13}, Landroidx/media3/ui/PlayerControlViewLayoutManager;->setShowButton(Landroid/view/View;Z)V

    .line 800
    iget-object v2, v9, Landroidx/media3/ui/PlayerControlView;->controlViewLayoutManager:Landroidx/media3/ui/PlayerControlViewLayoutManager;

    iget-object v3, v9, Landroidx/media3/ui/PlayerControlView;->subtitleButton:Landroid/widget/ImageView;

    invoke-virtual {v2, v3, v14}, Landroidx/media3/ui/PlayerControlViewLayoutManager;->setShowButton(Landroid/view/View;Z)V

    .line 801
    iget-object v2, v9, Landroidx/media3/ui/PlayerControlView;->controlViewLayoutManager:Landroidx/media3/ui/PlayerControlViewLayoutManager;

    iget-object v3, v9, Landroidx/media3/ui/PlayerControlView;->vrButton:Landroid/widget/ImageView;

    invoke-virtual {v2, v3, v15}, Landroidx/media3/ui/PlayerControlViewLayoutManager;->setShowButton(Landroid/view/View;Z)V

    .line 802
    iget-object v2, v9, Landroidx/media3/ui/PlayerControlView;->controlViewLayoutManager:Landroidx/media3/ui/PlayerControlViewLayoutManager;

    iget-object v3, v9, Landroidx/media3/ui/PlayerControlView;->repeatToggleButton:Landroid/widget/ImageView;

    move/from16 v37, v0

    .end local v0    # "showRewindButton":Z
    .local v37, "showRewindButton":Z
    iget v0, v9, Landroidx/media3/ui/PlayerControlView;->repeatToggleModes:I

    if-eqz v0, :cond_15

    const/4 v0, 0x1

    goto :goto_b

    :cond_15
    const/4 v0, 0x0

    :goto_b
    invoke-virtual {v2, v3, v0}, Landroidx/media3/ui/PlayerControlViewLayoutManager;->setShowButton(Landroid/view/View;Z)V

    .line 804
    new-instance v0, Landroidx/media3/ui/PlayerControlView$$ExternalSyntheticLambda2;

    invoke-direct {v0, v9}, Landroidx/media3/ui/PlayerControlView$$ExternalSyntheticLambda2;-><init>(Landroidx/media3/ui/PlayerControlView;)V

    invoke-virtual {v9, v0}, Landroidx/media3/ui/PlayerControlView;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 805
    return-void
.end method

.method static synthetic access$1000(Landroidx/media3/ui/PlayerControlView;)V
    .locals 0
    .param p0, "x0"    # Landroidx/media3/ui/PlayerControlView;

    .line 290
    invoke-direct {p0}, Landroidx/media3/ui/PlayerControlView;->updateTrackLists()V

    return-void
.end method

.method static synthetic access$1102(Landroidx/media3/ui/PlayerControlView;Z)Z
    .locals 0
    .param p0, "x0"    # Landroidx/media3/ui/PlayerControlView;
    .param p1, "x1"    # Z

    .line 290
    iput-boolean p1, p0, Landroidx/media3/ui/PlayerControlView;->scrubbing:Z

    return p1
.end method

.method static synthetic access$1200(Landroidx/media3/ui/PlayerControlView;)Landroid/widget/TextView;
    .locals 1
    .param p0, "x0"    # Landroidx/media3/ui/PlayerControlView;

    .line 290
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->positionView:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic access$1300(Landroidx/media3/ui/PlayerControlView;)Ljava/lang/StringBuilder;
    .locals 1
    .param p0, "x0"    # Landroidx/media3/ui/PlayerControlView;

    .line 290
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->formatBuilder:Ljava/lang/StringBuilder;

    return-object v0
.end method

.method static synthetic access$1400(Landroidx/media3/ui/PlayerControlView;)Ljava/util/Formatter;
    .locals 1
    .param p0, "x0"    # Landroidx/media3/ui/PlayerControlView;

    .line 290
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->formatter:Ljava/util/Formatter;

    return-object v0
.end method

.method static synthetic access$1500(Landroidx/media3/ui/PlayerControlView;)Landroidx/media3/ui/PlayerControlViewLayoutManager;
    .locals 1
    .param p0, "x0"    # Landroidx/media3/ui/PlayerControlView;

    .line 290
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->controlViewLayoutManager:Landroidx/media3/ui/PlayerControlViewLayoutManager;

    return-object v0
.end method

.method static synthetic access$1600(Landroidx/media3/ui/PlayerControlView;)Landroidx/media3/common/Player;
    .locals 1
    .param p0, "x0"    # Landroidx/media3/ui/PlayerControlView;

    .line 290
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->player:Landroidx/media3/common/Player;

    return-object v0
.end method

.method static synthetic access$1700(Landroidx/media3/ui/PlayerControlView;Landroidx/media3/common/Player;J)V
    .locals 0
    .param p0, "x0"    # Landroidx/media3/ui/PlayerControlView;
    .param p1, "x1"    # Landroidx/media3/common/Player;
    .param p2, "x2"    # J

    .line 290
    invoke-direct {p0, p1, p2, p3}, Landroidx/media3/ui/PlayerControlView;->seekToTimeBarPosition(Landroidx/media3/common/Player;J)V

    return-void
.end method

.method static synthetic access$1800(Landroidx/media3/ui/PlayerControlView;)Z
    .locals 1
    .param p0, "x0"    # Landroidx/media3/ui/PlayerControlView;

    .line 290
    iget-boolean v0, p0, Landroidx/media3/ui/PlayerControlView;->needToHideBars:Z

    return v0
.end method

.method static synthetic access$1900(Landroidx/media3/ui/PlayerControlView;)Landroid/widget/ImageView;
    .locals 1
    .param p0, "x0"    # Landroidx/media3/ui/PlayerControlView;

    .line 290
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->nextButton:Landroid/widget/ImageView;

    return-object v0
.end method

.method static synthetic access$2000(Landroidx/media3/ui/PlayerControlView;)Landroid/widget/ImageView;
    .locals 1
    .param p0, "x0"    # Landroidx/media3/ui/PlayerControlView;

    .line 290
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->previousButton:Landroid/widget/ImageView;

    return-object v0
.end method

.method static synthetic access$2100(Landroidx/media3/ui/PlayerControlView;)Landroid/view/View;
    .locals 1
    .param p0, "x0"    # Landroidx/media3/ui/PlayerControlView;

    .line 290
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->fastForwardButton:Landroid/view/View;

    return-object v0
.end method

.method static synthetic access$2200(Landroidx/media3/ui/PlayerControlView;)Landroid/view/View;
    .locals 1
    .param p0, "x0"    # Landroidx/media3/ui/PlayerControlView;

    .line 290
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->rewindButton:Landroid/view/View;

    return-object v0
.end method

.method static synthetic access$2300(Landroidx/media3/ui/PlayerControlView;)Landroid/widget/ImageView;
    .locals 1
    .param p0, "x0"    # Landroidx/media3/ui/PlayerControlView;

    .line 290
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->playPauseButton:Landroid/widget/ImageView;

    return-object v0
.end method

.method static synthetic access$2400(Landroidx/media3/ui/PlayerControlView;)Z
    .locals 1
    .param p0, "x0"    # Landroidx/media3/ui/PlayerControlView;

    .line 290
    iget-boolean v0, p0, Landroidx/media3/ui/PlayerControlView;->showPlayButtonIfSuppressed:Z

    return v0
.end method

.method static synthetic access$2500(Landroidx/media3/ui/PlayerControlView;)Landroid/widget/ImageView;
    .locals 1
    .param p0, "x0"    # Landroidx/media3/ui/PlayerControlView;

    .line 290
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->repeatToggleButton:Landroid/widget/ImageView;

    return-object v0
.end method

.method static synthetic access$2600(Landroidx/media3/ui/PlayerControlView;)I
    .locals 1
    .param p0, "x0"    # Landroidx/media3/ui/PlayerControlView;

    .line 290
    iget v0, p0, Landroidx/media3/ui/PlayerControlView;->repeatToggleModes:I

    return v0
.end method

.method static synthetic access$2700(Landroidx/media3/ui/PlayerControlView;)Landroid/widget/ImageView;
    .locals 1
    .param p0, "x0"    # Landroidx/media3/ui/PlayerControlView;

    .line 290
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->shuffleButton:Landroid/widget/ImageView;

    return-object v0
.end method

.method static synthetic access$2800(Landroidx/media3/ui/PlayerControlView;)Landroid/view/View;
    .locals 1
    .param p0, "x0"    # Landroidx/media3/ui/PlayerControlView;

    .line 290
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->settingsButton:Landroid/view/View;

    return-object v0
.end method

.method static synthetic access$2900(Landroidx/media3/ui/PlayerControlView;)Landroidx/media3/ui/PlayerControlView$SettingsAdapter;
    .locals 1
    .param p0, "x0"    # Landroidx/media3/ui/PlayerControlView;

    .line 290
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->settingsAdapter:Landroidx/media3/ui/PlayerControlView$SettingsAdapter;

    return-object v0
.end method

.method static synthetic access$300(Landroidx/media3/ui/PlayerControlView;)V
    .locals 0
    .param p0, "x0"    # Landroidx/media3/ui/PlayerControlView;

    .line 290
    invoke-direct {p0}, Landroidx/media3/ui/PlayerControlView;->updatePlayPauseButton()V

    return-void
.end method

.method static synthetic access$3000(Landroidx/media3/ui/PlayerControlView;Landroidx/recyclerview/widget/RecyclerView$Adapter;Landroid/view/View;)V
    .locals 0
    .param p0, "x0"    # Landroidx/media3/ui/PlayerControlView;
    .param p1, "x1"    # Landroidx/recyclerview/widget/RecyclerView$Adapter;
    .param p2, "x2"    # Landroid/view/View;

    .line 290
    invoke-direct {p0, p1, p2}, Landroidx/media3/ui/PlayerControlView;->displaySettingsWindow(Landroidx/recyclerview/widget/RecyclerView$Adapter;Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$3100(Landroidx/media3/ui/PlayerControlView;)Landroid/view/View;
    .locals 1
    .param p0, "x0"    # Landroidx/media3/ui/PlayerControlView;

    .line 290
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->playbackSpeedButton:Landroid/view/View;

    return-object v0
.end method

.method static synthetic access$3200(Landroidx/media3/ui/PlayerControlView;)Landroidx/media3/ui/PlayerControlView$PlaybackSpeedAdapter;
    .locals 1
    .param p0, "x0"    # Landroidx/media3/ui/PlayerControlView;

    .line 290
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->playbackSpeedAdapter:Landroidx/media3/ui/PlayerControlView$PlaybackSpeedAdapter;

    return-object v0
.end method

.method static synthetic access$3300(Landroidx/media3/ui/PlayerControlView;)Landroid/view/View;
    .locals 1
    .param p0, "x0"    # Landroidx/media3/ui/PlayerControlView;

    .line 290
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->audioTrackButton:Landroid/view/View;

    return-object v0
.end method

.method static synthetic access$3400(Landroidx/media3/ui/PlayerControlView;)Landroidx/media3/ui/PlayerControlView$AudioTrackSelectionAdapter;
    .locals 1
    .param p0, "x0"    # Landroidx/media3/ui/PlayerControlView;

    .line 290
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->audioTrackSelectionAdapter:Landroidx/media3/ui/PlayerControlView$AudioTrackSelectionAdapter;

    return-object v0
.end method

.method static synthetic access$3500(Landroidx/media3/ui/PlayerControlView;)Landroid/widget/ImageView;
    .locals 1
    .param p0, "x0"    # Landroidx/media3/ui/PlayerControlView;

    .line 290
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->subtitleButton:Landroid/widget/ImageView;

    return-object v0
.end method

.method static synthetic access$3600(Landroidx/media3/ui/PlayerControlView;)Landroidx/media3/ui/PlayerControlView$TextTrackSelectionAdapter;
    .locals 1
    .param p0, "x0"    # Landroidx/media3/ui/PlayerControlView;

    .line 290
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->textTrackSelectionAdapter:Landroidx/media3/ui/PlayerControlView$TextTrackSelectionAdapter;

    return-object v0
.end method

.method static synthetic access$400(Landroidx/media3/ui/PlayerControlView;)V
    .locals 0
    .param p0, "x0"    # Landroidx/media3/ui/PlayerControlView;

    .line 290
    invoke-direct {p0}, Landroidx/media3/ui/PlayerControlView;->updateProgress()V

    return-void
.end method

.method static synthetic access$4000(Landroidx/media3/ui/PlayerControlView;I)V
    .locals 0
    .param p0, "x0"    # Landroidx/media3/ui/PlayerControlView;
    .param p1, "x1"    # I

    .line 290
    invoke-direct {p0, p1}, Landroidx/media3/ui/PlayerControlView;->onSettingViewClicked(I)V

    return-void
.end method

.method static synthetic access$4100(Landroidx/media3/ui/PlayerControlView;F)V
    .locals 0
    .param p0, "x0"    # Landroidx/media3/ui/PlayerControlView;
    .param p1, "x1"    # F

    .line 290
    invoke-direct {p0, p1}, Landroidx/media3/ui/PlayerControlView;->setPlaybackSpeed(F)V

    return-void
.end method

.method static synthetic access$4200(Landroidx/media3/ui/PlayerControlView;)Landroid/widget/PopupWindow;
    .locals 1
    .param p0, "x0"    # Landroidx/media3/ui/PlayerControlView;

    .line 290
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->settingsWindow:Landroid/widget/PopupWindow;

    return-object v0
.end method

.method static synthetic access$4300(Landroidx/media3/ui/PlayerControlView;)Landroid/graphics/drawable/Drawable;
    .locals 1
    .param p0, "x0"    # Landroidx/media3/ui/PlayerControlView;

    .line 290
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->subtitleOnButtonDrawable:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method static synthetic access$4400(Landroidx/media3/ui/PlayerControlView;)Landroid/graphics/drawable/Drawable;
    .locals 1
    .param p0, "x0"    # Landroidx/media3/ui/PlayerControlView;

    .line 290
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->subtitleOffButtonDrawable:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method static synthetic access$4500(Landroidx/media3/ui/PlayerControlView;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Landroidx/media3/ui/PlayerControlView;

    .line 290
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->subtitleOnContentDescription:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$4600(Landroidx/media3/ui/PlayerControlView;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Landroidx/media3/ui/PlayerControlView;

    .line 290
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->subtitleOffContentDescription:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$500(Landroidx/media3/ui/PlayerControlView;)V
    .locals 0
    .param p0, "x0"    # Landroidx/media3/ui/PlayerControlView;

    .line 290
    invoke-direct {p0}, Landroidx/media3/ui/PlayerControlView;->updateRepeatModeButton()V

    return-void
.end method

.method static synthetic access$600(Landroidx/media3/ui/PlayerControlView;)V
    .locals 0
    .param p0, "x0"    # Landroidx/media3/ui/PlayerControlView;

    .line 290
    invoke-direct {p0}, Landroidx/media3/ui/PlayerControlView;->updateShuffleButton()V

    return-void
.end method

.method static synthetic access$700(Landroidx/media3/ui/PlayerControlView;)V
    .locals 0
    .param p0, "x0"    # Landroidx/media3/ui/PlayerControlView;

    .line 290
    invoke-direct {p0}, Landroidx/media3/ui/PlayerControlView;->updateNavigation()V

    return-void
.end method

.method static synthetic access$800(Landroidx/media3/ui/PlayerControlView;)V
    .locals 0
    .param p0, "x0"    # Landroidx/media3/ui/PlayerControlView;

    .line 290
    invoke-direct {p0}, Landroidx/media3/ui/PlayerControlView;->updateTimeline()V

    return-void
.end method

.method static synthetic access$900(Landroidx/media3/ui/PlayerControlView;)V
    .locals 0
    .param p0, "x0"    # Landroidx/media3/ui/PlayerControlView;

    .line 290
    invoke-direct {p0}, Landroidx/media3/ui/PlayerControlView;->updatePlaybackSpeedList()V

    return-void
.end method

.method private static canShowMultiWindowTimeBar(Landroidx/media3/common/Player;Landroidx/media3/common/Timeline$Window;)Z
    .locals 9
    .param p0, "player"    # Landroidx/media3/common/Player;
    .param p1, "window"    # Landroidx/media3/common/Timeline$Window;

    .line 1762
    const/16 v0, 0x11

    invoke-interface {p0, v0}, Landroidx/media3/common/Player;->isCommandAvailable(I)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 1763
    return v1

    .line 1765
    :cond_0
    invoke-interface {p0}, Landroidx/media3/common/Player;->getCurrentTimeline()Landroidx/media3/common/Timeline;

    move-result-object v0

    .line 1766
    .local v0, "timeline":Landroidx/media3/common/Timeline;
    invoke-virtual {v0}, Landroidx/media3/common/Timeline;->getWindowCount()I

    move-result v2

    .line 1767
    .local v2, "windowCount":I
    const/4 v3, 0x1

    if-le v2, v3, :cond_4

    const/16 v4, 0x64

    if-le v2, v4, :cond_1

    goto :goto_1

    .line 1770
    :cond_1
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_0
    if-ge v4, v2, :cond_3

    .line 1771
    invoke-virtual {v0, v4, p1}, Landroidx/media3/common/Timeline;->getWindow(ILandroidx/media3/common/Timeline$Window;)Landroidx/media3/common/Timeline$Window;

    move-result-object v5

    iget-wide v5, v5, Landroidx/media3/common/Timeline$Window;->durationUs:J

    const-wide v7, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v5, v5, v7

    if-nez v5, :cond_2

    .line 1772
    return v1

    .line 1770
    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 1775
    .end local v4    # "i":I
    :cond_3
    return v3

    .line 1768
    :cond_4
    :goto_1
    return v1
.end method

.method private displaySettingsWindow(Landroidx/recyclerview/widget/RecyclerView$Adapter;Landroid/view/View;)V
    .locals 3
    .param p2, "anchorView"    # Landroid/view/View;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
            "*>;",
            "Landroid/view/View;",
            ")V"
        }
    .end annotation

    .line 1515
    .local p1, "adapter":Landroidx/recyclerview/widget/RecyclerView$Adapter;, "Landroidx/recyclerview/widget/RecyclerView$Adapter<*>;"
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->settingsView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0, p1}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 1517
    invoke-direct {p0}, Landroidx/media3/ui/PlayerControlView;->updateSettingsWindowSize()V

    .line 1519
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroidx/media3/ui/PlayerControlView;->needToHideBars:Z

    .line 1520
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->settingsWindow:Landroid/widget/PopupWindow;

    invoke-virtual {v0}, Landroid/widget/PopupWindow;->dismiss()V

    .line 1521
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/media3/ui/PlayerControlView;->needToHideBars:Z

    .line 1523
    invoke-virtual {p0}, Landroidx/media3/ui/PlayerControlView;->getWidth()I

    move-result v0

    iget-object v1, p0, Landroidx/media3/ui/PlayerControlView;->settingsWindow:Landroid/widget/PopupWindow;

    invoke-virtual {v1}, Landroid/widget/PopupWindow;->getWidth()I

    move-result v1

    sub-int/2addr v0, v1

    iget v1, p0, Landroidx/media3/ui/PlayerControlView;->settingsWindowMargin:I

    sub-int/2addr v0, v1

    .line 1524
    .local v0, "xoff":I
    iget-object v1, p0, Landroidx/media3/ui/PlayerControlView;->settingsWindow:Landroid/widget/PopupWindow;

    invoke-virtual {v1}, Landroid/widget/PopupWindow;->getHeight()I

    move-result v1

    neg-int v1, v1

    iget v2, p0, Landroidx/media3/ui/PlayerControlView;->settingsWindowMargin:I

    sub-int/2addr v1, v2

    .line 1526
    .local v1, "yoff":I
    iget-object v2, p0, Landroidx/media3/ui/PlayerControlView;->settingsWindow:Landroid/widget/PopupWindow;

    invoke-virtual {v2, p2, v0, v1}, Landroid/widget/PopupWindow;->showAsDropDown(Landroid/view/View;II)V

    .line 1527
    return-void
.end method

.method private gatherSupportedTrackInfosOfType(Landroidx/media3/common/Tracks;I)Lcom/google/common/collect/ImmutableList;
    .locals 8
    .param p1, "tracks"    # Landroidx/media3/common/Tracks;
    .param p2, "trackType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/media3/common/Tracks;",
            "I)",
            "Lcom/google/common/collect/ImmutableList<",
            "Landroidx/media3/ui/PlayerControlView$TrackInformation;",
            ">;"
        }
    .end annotation

    .line 1339
    new-instance v0, Lcom/google/common/collect/ImmutableList$Builder;

    invoke-direct {v0}, Lcom/google/common/collect/ImmutableList$Builder;-><init>()V

    .line 1340
    .local v0, "trackInfos":Lcom/google/common/collect/ImmutableList$Builder;, "Lcom/google/common/collect/ImmutableList$Builder<Landroidx/media3/ui/PlayerControlView$TrackInformation;>;"
    invoke-virtual {p1}, Landroidx/media3/common/Tracks;->getGroups()Lcom/google/common/collect/ImmutableList;

    move-result-object v1

    .line 1341
    .local v1, "trackGroups":Ljava/util/List;, "Ljava/util/List<Landroidx/media3/common/Tracks$Group;>;"
    const/4 v2, 0x0

    .local v2, "trackGroupIndex":I
    :goto_0
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_4

    .line 1342
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/media3/common/Tracks$Group;

    .line 1343
    .local v3, "trackGroup":Landroidx/media3/common/Tracks$Group;
    invoke-virtual {v3}, Landroidx/media3/common/Tracks$Group;->getType()I

    move-result v4

    if-eq v4, p2, :cond_0

    .line 1344
    goto :goto_3

    .line 1346
    :cond_0
    const/4 v4, 0x0

    .local v4, "trackIndex":I
    :goto_1
    iget v5, v3, Landroidx/media3/common/Tracks$Group;->length:I

    if-ge v4, v5, :cond_3

    .line 1347
    invoke-virtual {v3, v4}, Landroidx/media3/common/Tracks$Group;->isTrackSupported(I)Z

    move-result v5

    if-nez v5, :cond_1

    .line 1348
    goto :goto_2

    .line 1350
    :cond_1
    invoke-virtual {v3, v4}, Landroidx/media3/common/Tracks$Group;->getTrackFormat(I)Landroidx/media3/common/Format;

    move-result-object v5

    .line 1351
    .local v5, "trackFormat":Landroidx/media3/common/Format;
    iget v6, v5, Landroidx/media3/common/Format;->selectionFlags:I

    and-int/lit8 v6, v6, 0x2

    if-eqz v6, :cond_2

    .line 1352
    goto :goto_2

    .line 1354
    :cond_2
    iget-object v6, p0, Landroidx/media3/ui/PlayerControlView;->trackNameProvider:Landroidx/media3/ui/TrackNameProvider;

    invoke-interface {v6, v5}, Landroidx/media3/ui/TrackNameProvider;->getTrackName(Landroidx/media3/common/Format;)Ljava/lang/String;

    move-result-object v6

    .line 1355
    .local v6, "trackName":Ljava/lang/String;
    new-instance v7, Landroidx/media3/ui/PlayerControlView$TrackInformation;

    invoke-direct {v7, p1, v2, v4, v6}, Landroidx/media3/ui/PlayerControlView$TrackInformation;-><init>(Landroidx/media3/common/Tracks;IILjava/lang/String;)V

    invoke-virtual {v0, v7}, Lcom/google/common/collect/ImmutableList$Builder;->add(Ljava/lang/Object;)Lcom/google/common/collect/ImmutableList$Builder;

    .line 1346
    .end local v5    # "trackFormat":Landroidx/media3/common/Format;
    .end local v6    # "trackName":Ljava/lang/String;
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 1341
    .end local v3    # "trackGroup":Landroidx/media3/common/Tracks$Group;
    .end local v4    # "trackIndex":I
    :cond_3
    :goto_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1358
    .end local v2    # "trackGroupIndex":I
    :cond_4
    invoke-virtual {v0}, Lcom/google/common/collect/ImmutableList$Builder;->build()Lcom/google/common/collect/ImmutableList;

    move-result-object v2

    return-object v2
.end method

.method private static getRepeatToggleModes(Landroid/content/res/TypedArray;I)I
    .locals 1
    .param p0, "a"    # Landroid/content/res/TypedArray;
    .param p1, "defaultValue"    # I

    .line 1801
    sget v0, Landroidx/media3/ui/R$styleable;->PlayerControlView_repeat_toggle_modes:I

    invoke-virtual {p0, v0, p1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v0

    return v0
.end method

.method private initTrackSelectionAdapter()V
    .locals 3

    .line 1321
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->textTrackSelectionAdapter:Landroidx/media3/ui/PlayerControlView$TextTrackSelectionAdapter;

    invoke-virtual {v0}, Landroidx/media3/ui/PlayerControlView$TextTrackSelectionAdapter;->clear()V

    .line 1322
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->audioTrackSelectionAdapter:Landroidx/media3/ui/PlayerControlView$AudioTrackSelectionAdapter;

    invoke-virtual {v0}, Landroidx/media3/ui/PlayerControlView$AudioTrackSelectionAdapter;->clear()V

    .line 1323
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->player:Landroidx/media3/common/Player;

    if-eqz v0, :cond_2

    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->player:Landroidx/media3/common/Player;

    .line 1324
    const/16 v1, 0x1e

    invoke-interface {v0, v1}, Landroidx/media3/common/Player;->isCommandAvailable(I)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->player:Landroidx/media3/common/Player;

    .line 1325
    const/16 v1, 0x1d

    invoke-interface {v0, v1}, Landroidx/media3/common/Player;->isCommandAvailable(I)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 1328
    :cond_0
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->player:Landroidx/media3/common/Player;

    invoke-interface {v0}, Landroidx/media3/common/Player;->getCurrentTracks()Landroidx/media3/common/Tracks;

    move-result-object v0

    .line 1329
    .local v0, "tracks":Landroidx/media3/common/Tracks;
    iget-object v1, p0, Landroidx/media3/ui/PlayerControlView;->audioTrackSelectionAdapter:Landroidx/media3/ui/PlayerControlView$AudioTrackSelectionAdapter;

    const/4 v2, 0x1

    invoke-direct {p0, v0, v2}, Landroidx/media3/ui/PlayerControlView;->gatherSupportedTrackInfosOfType(Landroidx/media3/common/Tracks;I)Lcom/google/common/collect/ImmutableList;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroidx/media3/ui/PlayerControlView$AudioTrackSelectionAdapter;->init(Ljava/util/List;)V

    .line 1330
    iget-object v1, p0, Landroidx/media3/ui/PlayerControlView;->controlViewLayoutManager:Landroidx/media3/ui/PlayerControlViewLayoutManager;

    iget-object v2, p0, Landroidx/media3/ui/PlayerControlView;->subtitleButton:Landroid/widget/ImageView;

    invoke-virtual {v1, v2}, Landroidx/media3/ui/PlayerControlViewLayoutManager;->getShowButton(Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1331
    iget-object v1, p0, Landroidx/media3/ui/PlayerControlView;->textTrackSelectionAdapter:Landroidx/media3/ui/PlayerControlView$TextTrackSelectionAdapter;

    const/4 v2, 0x3

    invoke-direct {p0, v0, v2}, Landroidx/media3/ui/PlayerControlView;->gatherSupportedTrackInfosOfType(Landroidx/media3/common/Tracks;I)Lcom/google/common/collect/ImmutableList;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroidx/media3/ui/PlayerControlView$TextTrackSelectionAdapter;->init(Ljava/util/List;)V

    goto :goto_0

    .line 1333
    :cond_1
    iget-object v1, p0, Landroidx/media3/ui/PlayerControlView;->textTrackSelectionAdapter:Landroidx/media3/ui/PlayerControlView$TextTrackSelectionAdapter;

    invoke-static {}, Lcom/google/common/collect/ImmutableList;->of()Lcom/google/common/collect/ImmutableList;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroidx/media3/ui/PlayerControlView$TextTrackSelectionAdapter;->init(Ljava/util/List;)V

    .line 1335
    :goto_0
    return-void

    .line 1326
    .end local v0    # "tracks":Landroidx/media3/common/Tracks;
    :cond_2
    :goto_1
    return-void
.end method

.method private static initializeFullscreenButton(Landroid/view/View;Landroid/view/View$OnClickListener;)V
    .locals 1
    .param p0, "fullscreenButton"    # Landroid/view/View;
    .param p1, "listener"    # Landroid/view/View$OnClickListener;

    .line 1779
    if-nez p0, :cond_0

    .line 1780
    return-void

    .line 1782
    :cond_0
    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    .line 1783
    invoke-virtual {p0, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1784
    return-void
.end method

.method private static isHandledMediaKey(I)Z
    .locals 1
    .param p0, "keyCode"    # I

    .line 1744
    const/16 v0, 0x5a

    if-eq p0, v0, :cond_1

    const/16 v0, 0x59

    if-eq p0, v0, :cond_1

    const/16 v0, 0x55

    if-eq p0, v0, :cond_1

    const/16 v0, 0x4f

    if-eq p0, v0, :cond_1

    const/16 v0, 0x7e

    if-eq p0, v0, :cond_1

    const/16 v0, 0x7f

    if-eq p0, v0, :cond_1

    const/16 v0, 0x57

    if-eq p0, v0, :cond_1

    const/16 v0, 0x58

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method private onFullscreenButtonClicked(Landroid/view/View;)V
    .locals 1
    .param p1, "v"    # Landroid/view/View;

    .line 1578
    iget-boolean v0, p0, Landroidx/media3/ui/PlayerControlView;->isFullscreen:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Landroidx/media3/ui/PlayerControlView;->updateIsFullscreen(Z)V

    .line 1579
    return-void
.end method

.method private onLayoutChange(Landroid/view/View;IIIIIIII)V
    .locals 13
    .param p1, "v"    # Landroid/view/View;
    .param p2, "left"    # I
    .param p3, "top"    # I
    .param p4, "right"    # I
    .param p5, "bottom"    # I
    .param p6, "oldLeft"    # I
    .param p7, "oldTop"    # I
    .param p8, "oldRight"    # I
    .param p9, "oldBottom"    # I

    .line 1722
    move-object v0, p0

    sub-int v1, p4, p2

    .line 1723
    .local v1, "width":I
    sub-int v2, p5, p3

    .line 1724
    .local v2, "height":I
    sub-int v3, p8, p6

    .line 1725
    .local v3, "oldWidth":I
    sub-int v4, p9, p7

    .line 1727
    .local v4, "oldHeight":I
    if-ne v1, v3, :cond_0

    if-eq v2, v4, :cond_1

    :cond_0
    iget-object v5, v0, Landroidx/media3/ui/PlayerControlView;->settingsWindow:Landroid/widget/PopupWindow;

    invoke-virtual {v5}, Landroid/widget/PopupWindow;->isShowing()Z

    move-result v5

    if-eqz v5, :cond_1

    .line 1728
    invoke-direct {p0}, Landroidx/media3/ui/PlayerControlView;->updateSettingsWindowSize()V

    .line 1729
    invoke-virtual {p0}, Landroidx/media3/ui/PlayerControlView;->getWidth()I

    move-result v5

    iget-object v6, v0, Landroidx/media3/ui/PlayerControlView;->settingsWindow:Landroid/widget/PopupWindow;

    invoke-virtual {v6}, Landroid/widget/PopupWindow;->getWidth()I

    move-result v6

    sub-int/2addr v5, v6

    iget v6, v0, Landroidx/media3/ui/PlayerControlView;->settingsWindowMargin:I

    sub-int/2addr v5, v6

    .line 1730
    .local v5, "xOffset":I
    iget-object v6, v0, Landroidx/media3/ui/PlayerControlView;->settingsWindow:Landroid/widget/PopupWindow;

    invoke-virtual {v6}, Landroid/widget/PopupWindow;->getHeight()I

    move-result v6

    neg-int v6, v6

    iget v7, v0, Landroidx/media3/ui/PlayerControlView;->settingsWindowMargin:I

    sub-int/2addr v6, v7

    .line 1731
    .local v6, "yOffset":I
    iget-object v7, v0, Landroidx/media3/ui/PlayerControlView;->settingsWindow:Landroid/widget/PopupWindow;

    const/4 v11, -0x1

    const/4 v12, -0x1

    move-object v8, p1

    move v9, v5

    move v10, v6

    invoke-virtual/range {v7 .. v12}, Landroid/widget/PopupWindow;->update(Landroid/view/View;IIII)V

    .line 1733
    .end local v5    # "xOffset":I
    .end local v6    # "yOffset":I
    :cond_1
    return-void
.end method

.method private onSettingViewClicked(I)V
    .locals 2
    .param p1, "position"    # I

    .line 1620
    if-nez p1, :cond_0

    .line 1621
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->playbackSpeedAdapter:Landroidx/media3/ui/PlayerControlView$PlaybackSpeedAdapter;

    iget-object v1, p0, Landroidx/media3/ui/PlayerControlView;->settingsButton:Landroid/view/View;

    invoke-static {v1}, Landroidx/media3/common/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    invoke-direct {p0, v0, v1}, Landroidx/media3/ui/PlayerControlView;->displaySettingsWindow(Landroidx/recyclerview/widget/RecyclerView$Adapter;Landroid/view/View;)V

    goto :goto_0

    .line 1622
    :cond_0
    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    .line 1623
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->audioTrackSelectionAdapter:Landroidx/media3/ui/PlayerControlView$AudioTrackSelectionAdapter;

    iget-object v1, p0, Landroidx/media3/ui/PlayerControlView;->settingsButton:Landroid/view/View;

    invoke-static {v1}, Landroidx/media3/common/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    invoke-direct {p0, v0, v1}, Landroidx/media3/ui/PlayerControlView;->displaySettingsWindow(Landroidx/recyclerview/widget/RecyclerView$Adapter;Landroid/view/View;)V

    goto :goto_0

    .line 1625
    :cond_1
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->settingsWindow:Landroid/widget/PopupWindow;

    invoke-virtual {v0}, Landroid/widget/PopupWindow;->dismiss()V

    .line 1627
    :goto_0
    return-void
.end method

.method private seekToTimeBarPosition(Landroidx/media3/common/Player;J)V
    .locals 6
    .param p1, "player"    # Landroidx/media3/common/Player;
    .param p2, "positionMs"    # J

    .line 1551
    iget-boolean v0, p0, Landroidx/media3/ui/PlayerControlView;->multiWindowTimeBar:Z

    if-eqz v0, :cond_2

    .line 1552
    const/16 v0, 0x11

    invoke-interface {p1, v0}, Landroidx/media3/common/Player;->isCommandAvailable(I)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1553
    const/16 v0, 0xa

    invoke-interface {p1, v0}, Landroidx/media3/common/Player;->isCommandAvailable(I)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1554
    invoke-interface {p1}, Landroidx/media3/common/Player;->getCurrentTimeline()Landroidx/media3/common/Timeline;

    move-result-object v0

    .line 1555
    .local v0, "timeline":Landroidx/media3/common/Timeline;
    invoke-virtual {v0}, Landroidx/media3/common/Timeline;->getWindowCount()I

    move-result v1

    .line 1556
    .local v1, "windowCount":I
    const/4 v2, 0x0

    .line 1558
    .local v2, "windowIndex":I
    :goto_0
    iget-object v3, p0, Landroidx/media3/ui/PlayerControlView;->window:Landroidx/media3/common/Timeline$Window;

    invoke-virtual {v0, v2, v3}, Landroidx/media3/common/Timeline;->getWindow(ILandroidx/media3/common/Timeline$Window;)Landroidx/media3/common/Timeline$Window;

    move-result-object v3

    invoke-virtual {v3}, Landroidx/media3/common/Timeline$Window;->getDurationMs()J

    move-result-wide v3

    .line 1559
    .local v3, "windowDurationMs":J
    cmp-long v5, p2, v3

    if-gez v5, :cond_0

    .line 1560
    goto :goto_1

    .line 1561
    :cond_0
    add-int/lit8 v5, v1, -0x1

    if-ne v2, v5, :cond_1

    .line 1563
    move-wide p2, v3

    .line 1564
    nop

    .line 1569
    .end local v3    # "windowDurationMs":J
    :goto_1
    invoke-interface {p1, v2, p2, p3}, Landroidx/media3/common/Player;->seekTo(IJ)V

    .line 1570
    .end local v0    # "timeline":Landroidx/media3/common/Timeline;
    .end local v1    # "windowCount":I
    .end local v2    # "windowIndex":I
    goto :goto_2

    .line 1566
    .restart local v0    # "timeline":Landroidx/media3/common/Timeline;
    .restart local v1    # "windowCount":I
    .restart local v2    # "windowIndex":I
    .restart local v3    # "windowDurationMs":J
    :cond_1
    sub-long/2addr p2, v3

    .line 1567
    nop

    .end local v3    # "windowDurationMs":J
    add-int/lit8 v2, v2, 0x1

    .line 1568
    goto :goto_0

    .line 1571
    .end local v0    # "timeline":Landroidx/media3/common/Timeline;
    .end local v1    # "windowCount":I
    .end local v2    # "windowIndex":I
    :cond_2
    const/4 v0, 0x5

    invoke-interface {p1, v0}, Landroidx/media3/common/Player;->isCommandAvailable(I)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1572
    invoke-interface {p1, p2, p3}, Landroidx/media3/common/Player;->seekTo(J)V

    .line 1574
    :cond_3
    :goto_2
    invoke-direct {p0}, Landroidx/media3/ui/PlayerControlView;->updateProgress()V

    .line 1575
    return-void
.end method

.method private setPlaybackSpeed(F)V
    .locals 2
    .param p1, "speed"    # F

    .line 1530
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->player:Landroidx/media3/common/Player;

    if-eqz v0, :cond_1

    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->player:Landroidx/media3/common/Player;

    const/16 v1, 0xd

    invoke-interface {v0, v1}, Landroidx/media3/common/Player;->isCommandAvailable(I)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 1533
    :cond_0
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->player:Landroidx/media3/common/Player;

    iget-object v1, p0, Landroidx/media3/ui/PlayerControlView;->player:Landroidx/media3/common/Player;

    invoke-interface {v1}, Landroidx/media3/common/Player;->getPlaybackParameters()Landroidx/media3/common/PlaybackParameters;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroidx/media3/common/PlaybackParameters;->withSpeed(F)Landroidx/media3/common/PlaybackParameters;

    move-result-object v1

    invoke-interface {v0, v1}, Landroidx/media3/common/Player;->setPlaybackParameters(Landroidx/media3/common/PlaybackParameters;)V

    .line 1534
    return-void

    .line 1531
    :cond_1
    :goto_0
    return-void
.end method

.method private shouldEnablePlayPauseButton()Z
    .locals 3

    .line 1736
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->player:Landroidx/media3/common/Player;

    if-eqz v0, :cond_1

    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->player:Landroidx/media3/common/Player;

    .line 1737
    const/4 v1, 0x1

    invoke-interface {v0, v1}, Landroidx/media3/common/Player;->isCommandAvailable(I)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->player:Landroidx/media3/common/Player;

    .line 1738
    const/16 v2, 0x11

    invoke-interface {v0, v2}, Landroidx/media3/common/Player;->isCommandAvailable(I)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->player:Landroidx/media3/common/Player;

    .line 1739
    invoke-interface {v0}, Landroidx/media3/common/Player;->getCurrentTimeline()Landroidx/media3/common/Timeline;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/media3/common/Timeline;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    .line 1736
    :goto_0
    return v1
.end method

.method private updateButton(ZLandroid/view/View;)V
    .locals 1
    .param p1, "enabled"    # Z
    .param p2, "view"    # Landroid/view/View;

    .line 1543
    if-nez p2, :cond_0

    .line 1544
    return-void

    .line 1546
    :cond_0
    invoke-virtual {p2, p1}, Landroid/view/View;->setEnabled(Z)V

    .line 1547
    if-eqz p1, :cond_1

    iget v0, p0, Landroidx/media3/ui/PlayerControlView;->buttonAlphaEnabled:F

    goto :goto_0

    :cond_1
    iget v0, p0, Landroidx/media3/ui/PlayerControlView;->buttonAlphaDisabled:F

    :goto_0
    invoke-virtual {p2, v0}, Landroid/view/View;->setAlpha(F)V

    .line 1548
    return-void
.end method

.method private updateFastForwardButton()V
    .locals 7

    .line 1240
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->player:Landroidx/media3/common/Player;

    if-eqz v0, :cond_0

    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->player:Landroidx/media3/common/Player;

    invoke-interface {v0}, Landroidx/media3/common/Player;->getSeekForwardIncrement()J

    move-result-wide v0

    goto :goto_0

    :cond_0
    const-wide/16 v0, 0x3a98

    .line 1241
    .local v0, "fastForwardMs":J
    :goto_0
    const-wide/16 v2, 0x3e8

    div-long v2, v0, v2

    long-to-int v2, v2

    .line 1242
    .local v2, "fastForwardSec":I
    iget-object v3, p0, Landroidx/media3/ui/PlayerControlView;->fastForwardButtonTextView:Landroid/widget/TextView;

    if-eqz v3, :cond_1

    .line 1243
    iget-object v3, p0, Landroidx/media3/ui/PlayerControlView;->fastForwardButtonTextView:Landroid/widget/TextView;

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1245
    :cond_1
    iget-object v3, p0, Landroidx/media3/ui/PlayerControlView;->fastForwardButton:Landroid/view/View;

    if-eqz v3, :cond_2

    .line 1246
    iget-object v3, p0, Landroidx/media3/ui/PlayerControlView;->fastForwardButton:Landroid/view/View;

    iget-object v4, p0, Landroidx/media3/ui/PlayerControlView;->resources:Landroid/content/res/Resources;

    sget v5, Landroidx/media3/ui/R$plurals;->exo_controls_fastforward_by_amount_description:I

    .line 1250
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    .line 1247
    invoke-virtual {v4, v5, v2, v6}, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 1246
    invoke-virtual {v3, v4}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 1252
    :cond_2
    return-void
.end method

.method private updateFullscreenButtonForState(Landroid/widget/ImageView;Z)V
    .locals 1
    .param p1, "fullscreenButton"    # Landroid/widget/ImageView;
    .param p2, "isFullscreen"    # Z

    .line 1607
    if-nez p1, :cond_0

    .line 1608
    return-void

    .line 1610
    :cond_0
    if-eqz p2, :cond_1

    .line 1611
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->fullscreenExitDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1612
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->fullscreenExitContentDescription:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 1614
    :cond_1
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->fullscreenEnterDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1615
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->fullscreenEnterContentDescription:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 1617
    :goto_0
    return-void
.end method

.method private static updateFullscreenButtonVisibility(Landroid/view/View;Z)V
    .locals 1
    .param p0, "fullscreenButton"    # Landroid/view/View;
    .param p1, "visible"    # Z

    .line 1788
    if-nez p0, :cond_0

    .line 1789
    return-void

    .line 1791
    :cond_0
    if-eqz p1, :cond_1

    .line 1792
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 1794
    :cond_1
    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    .line 1796
    :goto_0
    return-void
.end method

.method private updateNavigation()V
    .locals 7

    .line 1187
    invoke-virtual {p0}, Landroidx/media3/ui/PlayerControlView;->isVisible()Z

    move-result v0

    if-eqz v0, :cond_6

    iget-boolean v0, p0, Landroidx/media3/ui/PlayerControlView;->isAttachedToWindow:Z

    if-nez v0, :cond_0

    goto :goto_1

    .line 1191
    :cond_0
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->player:Landroidx/media3/common/Player;

    .line 1192
    .local v0, "player":Landroidx/media3/common/Player;
    const/4 v1, 0x0

    .line 1193
    .local v1, "enableSeeking":Z
    const/4 v2, 0x0

    .line 1194
    .local v2, "enablePrevious":Z
    const/4 v3, 0x0

    .line 1195
    .local v3, "enableRewind":Z
    const/4 v4, 0x0

    .line 1196
    .local v4, "enableFastForward":Z
    const/4 v5, 0x0

    .line 1197
    .local v5, "enableNext":Z
    if-eqz v0, :cond_2

    .line 1199
    iget-boolean v6, p0, Landroidx/media3/ui/PlayerControlView;->showMultiWindowTimeBar:Z

    if-eqz v6, :cond_1

    iget-object v6, p0, Landroidx/media3/ui/PlayerControlView;->window:Landroidx/media3/common/Timeline$Window;

    invoke-static {v0, v6}, Landroidx/media3/ui/PlayerControlView;->canShowMultiWindowTimeBar(Landroidx/media3/common/Player;Landroidx/media3/common/Timeline$Window;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 1200
    const/16 v6, 0xa

    invoke-interface {v0, v6}, Landroidx/media3/common/Player;->isCommandAvailable(I)Z

    move-result v6

    goto :goto_0

    .line 1201
    :cond_1
    const/4 v6, 0x5

    invoke-interface {v0, v6}, Landroidx/media3/common/Player;->isCommandAvailable(I)Z

    move-result v6

    :goto_0
    move v1, v6

    .line 1202
    const/4 v6, 0x7

    invoke-interface {v0, v6}, Landroidx/media3/common/Player;->isCommandAvailable(I)Z

    move-result v2

    .line 1203
    const/16 v6, 0xb

    invoke-interface {v0, v6}, Landroidx/media3/common/Player;->isCommandAvailable(I)Z

    move-result v3

    .line 1204
    const/16 v6, 0xc

    invoke-interface {v0, v6}, Landroidx/media3/common/Player;->isCommandAvailable(I)Z

    move-result v4

    .line 1205
    const/16 v6, 0x9

    invoke-interface {v0, v6}, Landroidx/media3/common/Player;->isCommandAvailable(I)Z

    move-result v5

    .line 1208
    :cond_2
    if-eqz v3, :cond_3

    .line 1209
    invoke-direct {p0}, Landroidx/media3/ui/PlayerControlView;->updateRewindButton()V

    .line 1211
    :cond_3
    if-eqz v4, :cond_4

    .line 1212
    invoke-direct {p0}, Landroidx/media3/ui/PlayerControlView;->updateFastForwardButton()V

    .line 1215
    :cond_4
    iget-object v6, p0, Landroidx/media3/ui/PlayerControlView;->previousButton:Landroid/widget/ImageView;

    invoke-direct {p0, v2, v6}, Landroidx/media3/ui/PlayerControlView;->updateButton(ZLandroid/view/View;)V

    .line 1216
    iget-object v6, p0, Landroidx/media3/ui/PlayerControlView;->rewindButton:Landroid/view/View;

    invoke-direct {p0, v3, v6}, Landroidx/media3/ui/PlayerControlView;->updateButton(ZLandroid/view/View;)V

    .line 1217
    iget-object v6, p0, Landroidx/media3/ui/PlayerControlView;->fastForwardButton:Landroid/view/View;

    invoke-direct {p0, v4, v6}, Landroidx/media3/ui/PlayerControlView;->updateButton(ZLandroid/view/View;)V

    .line 1218
    iget-object v6, p0, Landroidx/media3/ui/PlayerControlView;->nextButton:Landroid/widget/ImageView;

    invoke-direct {p0, v5, v6}, Landroidx/media3/ui/PlayerControlView;->updateButton(ZLandroid/view/View;)V

    .line 1219
    iget-object v6, p0, Landroidx/media3/ui/PlayerControlView;->timeBar:Landroidx/media3/ui/TimeBar;

    if-eqz v6, :cond_5

    .line 1220
    iget-object v6, p0, Landroidx/media3/ui/PlayerControlView;->timeBar:Landroidx/media3/ui/TimeBar;

    invoke-interface {v6, v1}, Landroidx/media3/ui/TimeBar;->setEnabled(Z)V

    .line 1222
    :cond_5
    return-void

    .line 1188
    .end local v0    # "player":Landroidx/media3/common/Player;
    .end local v1    # "enableSeeking":Z
    .end local v2    # "enablePrevious":Z
    .end local v3    # "enableRewind":Z
    .end local v4    # "enableFastForward":Z
    .end local v5    # "enableNext":Z
    :cond_6
    :goto_1
    return-void
.end method

.method private updatePlayPauseButton()V
    .locals 5

    .line 1167
    invoke-virtual {p0}, Landroidx/media3/ui/PlayerControlView;->isVisible()Z

    move-result v0

    if-eqz v0, :cond_4

    iget-boolean v0, p0, Landroidx/media3/ui/PlayerControlView;->isAttachedToWindow:Z

    if-nez v0, :cond_0

    goto :goto_2

    .line 1170
    :cond_0
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->playPauseButton:Landroid/widget/ImageView;

    if-eqz v0, :cond_3

    .line 1171
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->player:Landroidx/media3/common/Player;

    iget-boolean v1, p0, Landroidx/media3/ui/PlayerControlView;->showPlayButtonIfSuppressed:Z

    invoke-static {v0, v1}, Landroidx/media3/common/util/Util;->shouldShowPlayButton(Landroidx/media3/common/Player;Z)Z

    move-result v0

    .line 1172
    .local v0, "shouldShowPlayButton":Z
    if-eqz v0, :cond_1

    iget-object v1, p0, Landroidx/media3/ui/PlayerControlView;->playButtonDrawable:Landroid/graphics/drawable/Drawable;

    goto :goto_0

    :cond_1
    iget-object v1, p0, Landroidx/media3/ui/PlayerControlView;->pauseButtonDrawable:Landroid/graphics/drawable/Drawable;

    .line 1175
    .local v1, "drawable":Landroid/graphics/drawable/Drawable;
    :goto_0
    if-eqz v0, :cond_2

    .line 1176
    sget v2, Landroidx/media3/ui/R$string;->exo_controls_play_description:I

    goto :goto_1

    .line 1177
    :cond_2
    sget v2, Landroidx/media3/ui/R$string;->exo_controls_pause_description:I

    :goto_1
    nop

    .line 1178
    .local v2, "stringRes":I
    iget-object v3, p0, Landroidx/media3/ui/PlayerControlView;->playPauseButton:Landroid/widget/ImageView;

    invoke-virtual {v3, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1179
    iget-object v3, p0, Landroidx/media3/ui/PlayerControlView;->playPauseButton:Landroid/widget/ImageView;

    iget-object v4, p0, Landroidx/media3/ui/PlayerControlView;->resources:Landroid/content/res/Resources;

    invoke-virtual {v4, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 1181
    invoke-direct {p0}, Landroidx/media3/ui/PlayerControlView;->shouldEnablePlayPauseButton()Z

    move-result v3

    .line 1182
    .local v3, "enablePlayPause":Z
    iget-object v4, p0, Landroidx/media3/ui/PlayerControlView;->playPauseButton:Landroid/widget/ImageView;

    invoke-direct {p0, v3, v4}, Landroidx/media3/ui/PlayerControlView;->updateButton(ZLandroid/view/View;)V

    .line 1184
    .end local v0    # "shouldShowPlayButton":Z
    .end local v1    # "drawable":Landroid/graphics/drawable/Drawable;
    .end local v2    # "stringRes":I
    .end local v3    # "enablePlayPause":Z
    :cond_3
    return-void

    .line 1168
    :cond_4
    :goto_2
    return-void
.end method

.method private updatePlaybackSpeedList()V
    .locals 3

    .line 1487
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->player:Landroidx/media3/common/Player;

    if-nez v0, :cond_0

    .line 1488
    return-void

    .line 1490
    :cond_0
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->playbackSpeedAdapter:Landroidx/media3/ui/PlayerControlView$PlaybackSpeedAdapter;

    iget-object v1, p0, Landroidx/media3/ui/PlayerControlView;->player:Landroidx/media3/common/Player;

    invoke-interface {v1}, Landroidx/media3/common/Player;->getPlaybackParameters()Landroidx/media3/common/PlaybackParameters;

    move-result-object v1

    iget v1, v1, Landroidx/media3/common/PlaybackParameters;->speed:F

    invoke-virtual {v0, v1}, Landroidx/media3/ui/PlayerControlView$PlaybackSpeedAdapter;->updateSelectedIndex(F)V

    .line 1491
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->settingsAdapter:Landroidx/media3/ui/PlayerControlView$SettingsAdapter;

    iget-object v1, p0, Landroidx/media3/ui/PlayerControlView;->playbackSpeedAdapter:Landroidx/media3/ui/PlayerControlView$PlaybackSpeedAdapter;

    .line 1492
    invoke-virtual {v1}, Landroidx/media3/ui/PlayerControlView$PlaybackSpeedAdapter;->getSelectedText()Ljava/lang/String;

    move-result-object v1

    .line 1491
    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Landroidx/media3/ui/PlayerControlView$SettingsAdapter;->setSubTextAtPosition(ILjava/lang/String;)V

    .line 1493
    invoke-direct {p0}, Landroidx/media3/ui/PlayerControlView;->updateSettingsButton()V

    .line 1494
    return-void
.end method

.method private updateProgress()V
    .locals 20

    .line 1441
    move-object/from16 v0, p0

    invoke-virtual/range {p0 .. p0}, Landroidx/media3/ui/PlayerControlView;->isVisible()Z

    move-result v1

    if-eqz v1, :cond_a

    iget-boolean v1, v0, Landroidx/media3/ui/PlayerControlView;->isAttachedToWindow:Z

    if-nez v1, :cond_0

    goto/16 :goto_4

    .line 1444
    :cond_0
    iget-object v1, v0, Landroidx/media3/ui/PlayerControlView;->player:Landroidx/media3/common/Player;

    .line 1445
    .local v1, "player":Landroidx/media3/common/Player;
    const-wide/16 v2, 0x0

    .line 1446
    .local v2, "position":J
    const-wide/16 v4, 0x0

    .line 1447
    .local v4, "bufferedPosition":J
    if-eqz v1, :cond_1

    const/16 v6, 0x10

    invoke-interface {v1, v6}, Landroidx/media3/common/Player;->isCommandAvailable(I)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 1448
    iget-wide v6, v0, Landroidx/media3/ui/PlayerControlView;->currentWindowOffset:J

    invoke-interface {v1}, Landroidx/media3/common/Player;->getContentPosition()J

    move-result-wide v8

    add-long v2, v6, v8

    .line 1449
    iget-wide v6, v0, Landroidx/media3/ui/PlayerControlView;->currentWindowOffset:J

    invoke-interface {v1}, Landroidx/media3/common/Player;->getContentBufferedPosition()J

    move-result-wide v8

    add-long v4, v6, v8

    .line 1451
    :cond_1
    iget-object v6, v0, Landroidx/media3/ui/PlayerControlView;->positionView:Landroid/widget/TextView;

    if-eqz v6, :cond_2

    iget-boolean v6, v0, Landroidx/media3/ui/PlayerControlView;->scrubbing:Z

    if-nez v6, :cond_2

    .line 1452
    iget-object v6, v0, Landroidx/media3/ui/PlayerControlView;->positionView:Landroid/widget/TextView;

    iget-object v7, v0, Landroidx/media3/ui/PlayerControlView;->formatBuilder:Ljava/lang/StringBuilder;

    iget-object v8, v0, Landroidx/media3/ui/PlayerControlView;->formatter:Ljava/util/Formatter;

    invoke-static {v7, v8, v2, v3}, Landroidx/media3/common/util/Util;->getStringForTime(Ljava/lang/StringBuilder;Ljava/util/Formatter;J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1454
    :cond_2
    iget-object v6, v0, Landroidx/media3/ui/PlayerControlView;->timeBar:Landroidx/media3/ui/TimeBar;

    if-eqz v6, :cond_3

    .line 1455
    iget-object v6, v0, Landroidx/media3/ui/PlayerControlView;->timeBar:Landroidx/media3/ui/TimeBar;

    invoke-interface {v6, v2, v3}, Landroidx/media3/ui/TimeBar;->setPosition(J)V

    .line 1456
    iget-object v6, v0, Landroidx/media3/ui/PlayerControlView;->timeBar:Landroidx/media3/ui/TimeBar;

    invoke-interface {v6, v4, v5}, Landroidx/media3/ui/TimeBar;->setBufferedPosition(J)V

    .line 1458
    :cond_3
    iget-object v6, v0, Landroidx/media3/ui/PlayerControlView;->progressUpdateListener:Landroidx/media3/ui/PlayerControlView$ProgressUpdateListener;

    if-eqz v6, :cond_4

    .line 1459
    iget-object v6, v0, Landroidx/media3/ui/PlayerControlView;->progressUpdateListener:Landroidx/media3/ui/PlayerControlView$ProgressUpdateListener;

    invoke-interface {v6, v2, v3, v4, v5}, Landroidx/media3/ui/PlayerControlView$ProgressUpdateListener;->onProgressUpdate(JJ)V

    .line 1463
    :cond_4
    iget-object v6, v0, Landroidx/media3/ui/PlayerControlView;->updateProgressAction:Ljava/lang/Runnable;

    invoke-virtual {v0, v6}, Landroidx/media3/ui/PlayerControlView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 1464
    const/4 v6, 0x1

    if-nez v1, :cond_5

    move v7, v6

    goto :goto_0

    :cond_5
    invoke-interface {v1}, Landroidx/media3/common/Player;->getPlaybackState()I

    move-result v7

    .line 1465
    .local v7, "playbackState":I
    :goto_0
    const-wide/16 v8, 0x3e8

    if-eqz v1, :cond_8

    invoke-interface {v1}, Landroidx/media3/common/Player;->isPlaying()Z

    move-result v10

    if-eqz v10, :cond_8

    .line 1467
    iget-object v6, v0, Landroidx/media3/ui/PlayerControlView;->timeBar:Landroidx/media3/ui/TimeBar;

    if-eqz v6, :cond_6

    iget-object v6, v0, Landroidx/media3/ui/PlayerControlView;->timeBar:Landroidx/media3/ui/TimeBar;

    invoke-interface {v6}, Landroidx/media3/ui/TimeBar;->getPreferredUpdateDelay()J

    move-result-wide v10

    goto :goto_1

    :cond_6
    move-wide v10, v8

    .line 1470
    .local v10, "mediaTimeDelayMs":J
    :goto_1
    rem-long v12, v2, v8

    sub-long v12, v8, v12

    .line 1471
    .local v12, "mediaTimeUntilNextFullSecondMs":J
    invoke-static {v10, v11, v12, v13}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v10

    .line 1474
    invoke-interface {v1}, Landroidx/media3/common/Player;->getPlaybackParameters()Landroidx/media3/common/PlaybackParameters;

    move-result-object v6

    iget v6, v6, Landroidx/media3/common/PlaybackParameters;->speed:F

    .line 1476
    .local v6, "playbackSpeed":F
    const/4 v14, 0x0

    cmpl-float v14, v6, v14

    if-lez v14, :cond_7

    long-to-float v8, v10

    div-float/2addr v8, v6

    float-to-long v8, v8

    :cond_7
    move-wide v14, v8

    .line 1479
    .local v14, "delayMs":J
    iget v8, v0, Landroidx/media3/ui/PlayerControlView;->timeBarMinUpdateIntervalMs:I

    int-to-long v8, v8

    const-wide/16 v18, 0x3e8

    move-wide/from16 v16, v8

    invoke-static/range {v14 .. v19}, Landroidx/media3/common/util/Util;->constrainValue(JJJ)J

    move-result-wide v8

    .line 1480
    .end local v14    # "delayMs":J
    .local v8, "delayMs":J
    iget-object v14, v0, Landroidx/media3/ui/PlayerControlView;->updateProgressAction:Ljava/lang/Runnable;

    invoke-virtual {v0, v14, v8, v9}, Landroidx/media3/ui/PlayerControlView;->postDelayed(Ljava/lang/Runnable;J)Z

    .end local v6    # "playbackSpeed":F
    .end local v8    # "delayMs":J
    .end local v10    # "mediaTimeDelayMs":J
    .end local v12    # "mediaTimeUntilNextFullSecondMs":J
    goto :goto_2

    .line 1481
    :cond_8
    const/4 v10, 0x4

    if-eq v7, v10, :cond_9

    if-eq v7, v6, :cond_9

    .line 1482
    iget-object v6, v0, Landroidx/media3/ui/PlayerControlView;->updateProgressAction:Ljava/lang/Runnable;

    invoke-virtual {v0, v6, v8, v9}, Landroidx/media3/ui/PlayerControlView;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_3

    .line 1481
    :cond_9
    :goto_2
    nop

    .line 1484
    :goto_3
    return-void

    .line 1442
    .end local v1    # "player":Landroidx/media3/common/Player;
    .end local v2    # "position":J
    .end local v4    # "bufferedPosition":J
    .end local v7    # "playbackState":I
    :cond_a
    :goto_4
    return-void
.end method

.method private updateRepeatModeButton()V
    .locals 3

    .line 1255
    invoke-virtual {p0}, Landroidx/media3/ui/PlayerControlView;->isVisible()Z

    move-result v0

    if-eqz v0, :cond_4

    iget-boolean v0, p0, Landroidx/media3/ui/PlayerControlView;->isAttachedToWindow:Z

    if-eqz v0, :cond_4

    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->repeatToggleButton:Landroid/widget/ImageView;

    if-nez v0, :cond_0

    goto :goto_2

    .line 1259
    :cond_0
    iget v0, p0, Landroidx/media3/ui/PlayerControlView;->repeatToggleModes:I

    const/4 v1, 0x0

    if-nez v0, :cond_1

    .line 1260
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->repeatToggleButton:Landroid/widget/ImageView;

    invoke-direct {p0, v1, v0}, Landroidx/media3/ui/PlayerControlView;->updateButton(ZLandroid/view/View;)V

    .line 1261
    return-void

    .line 1264
    :cond_1
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->player:Landroidx/media3/common/Player;

    .line 1265
    .local v0, "player":Landroidx/media3/common/Player;
    if-eqz v0, :cond_3

    const/16 v2, 0xf

    invoke-interface {v0, v2}, Landroidx/media3/common/Player;->isCommandAvailable(I)Z

    move-result v2

    if-nez v2, :cond_2

    goto :goto_1

    .line 1272
    :cond_2
    const/4 v1, 0x1

    iget-object v2, p0, Landroidx/media3/ui/PlayerControlView;->repeatToggleButton:Landroid/widget/ImageView;

    invoke-direct {p0, v1, v2}, Landroidx/media3/ui/PlayerControlView;->updateButton(ZLandroid/view/View;)V

    .line 1273
    invoke-interface {v0}, Landroidx/media3/common/Player;->getRepeatMode()I

    move-result v1

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    .line 1283
    :pswitch_0
    iget-object v1, p0, Landroidx/media3/ui/PlayerControlView;->repeatToggleButton:Landroid/widget/ImageView;

    iget-object v2, p0, Landroidx/media3/ui/PlayerControlView;->repeatAllButtonDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1284
    iget-object v1, p0, Landroidx/media3/ui/PlayerControlView;->repeatToggleButton:Landroid/widget/ImageView;

    iget-object v2, p0, Landroidx/media3/ui/PlayerControlView;->repeatAllButtonContentDescription:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 1285
    goto :goto_0

    .line 1279
    :pswitch_1
    iget-object v1, p0, Landroidx/media3/ui/PlayerControlView;->repeatToggleButton:Landroid/widget/ImageView;

    iget-object v2, p0, Landroidx/media3/ui/PlayerControlView;->repeatOneButtonDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1280
    iget-object v1, p0, Landroidx/media3/ui/PlayerControlView;->repeatToggleButton:Landroid/widget/ImageView;

    iget-object v2, p0, Landroidx/media3/ui/PlayerControlView;->repeatOneButtonContentDescription:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 1281
    goto :goto_0

    .line 1275
    :pswitch_2
    iget-object v1, p0, Landroidx/media3/ui/PlayerControlView;->repeatToggleButton:Landroid/widget/ImageView;

    iget-object v2, p0, Landroidx/media3/ui/PlayerControlView;->repeatOffButtonDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1276
    iget-object v1, p0, Landroidx/media3/ui/PlayerControlView;->repeatToggleButton:Landroid/widget/ImageView;

    iget-object v2, p0, Landroidx/media3/ui/PlayerControlView;->repeatOffButtonContentDescription:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 1277
    nop

    .line 1289
    :goto_0
    return-void

    .line 1266
    :cond_3
    :goto_1
    iget-object v2, p0, Landroidx/media3/ui/PlayerControlView;->repeatToggleButton:Landroid/widget/ImageView;

    invoke-direct {p0, v1, v2}, Landroidx/media3/ui/PlayerControlView;->updateButton(ZLandroid/view/View;)V

    .line 1267
    iget-object v1, p0, Landroidx/media3/ui/PlayerControlView;->repeatToggleButton:Landroid/widget/ImageView;

    iget-object v2, p0, Landroidx/media3/ui/PlayerControlView;->repeatOffButtonDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1268
    iget-object v1, p0, Landroidx/media3/ui/PlayerControlView;->repeatToggleButton:Landroid/widget/ImageView;

    iget-object v2, p0, Landroidx/media3/ui/PlayerControlView;->repeatOffButtonContentDescription:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 1269
    return-void

    .line 1256
    .end local v0    # "player":Landroidx/media3/common/Player;
    :cond_4
    :goto_2
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private updateRewindButton()V
    .locals 7

    .line 1226
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->player:Landroidx/media3/common/Player;

    if-eqz v0, :cond_0

    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->player:Landroidx/media3/common/Player;

    invoke-interface {v0}, Landroidx/media3/common/Player;->getSeekBackIncrement()J

    move-result-wide v0

    goto :goto_0

    :cond_0
    const-wide/16 v0, 0x1388

    .line 1227
    .local v0, "rewindMs":J
    :goto_0
    const-wide/16 v2, 0x3e8

    div-long v2, v0, v2

    long-to-int v2, v2

    .line 1228
    .local v2, "rewindSec":I
    iget-object v3, p0, Landroidx/media3/ui/PlayerControlView;->rewindButtonTextView:Landroid/widget/TextView;

    if-eqz v3, :cond_1

    .line 1229
    iget-object v3, p0, Landroidx/media3/ui/PlayerControlView;->rewindButtonTextView:Landroid/widget/TextView;

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1231
    :cond_1
    iget-object v3, p0, Landroidx/media3/ui/PlayerControlView;->rewindButton:Landroid/view/View;

    if-eqz v3, :cond_2

    .line 1232
    iget-object v3, p0, Landroidx/media3/ui/PlayerControlView;->rewindButton:Landroid/view/View;

    iget-object v4, p0, Landroidx/media3/ui/PlayerControlView;->resources:Landroid/content/res/Resources;

    sget v5, Landroidx/media3/ui/R$plurals;->exo_controls_rewind_by_amount_description:I

    .line 1234
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    .line 1233
    invoke-virtual {v4, v5, v2, v6}, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 1232
    invoke-virtual {v3, v4}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 1236
    :cond_2
    return-void
.end method

.method private updateSettingsButton()V
    .locals 2

    .line 1497
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->settingsAdapter:Landroidx/media3/ui/PlayerControlView$SettingsAdapter;

    invoke-virtual {v0}, Landroidx/media3/ui/PlayerControlView$SettingsAdapter;->hasSettingsToShow()Z

    move-result v0

    iget-object v1, p0, Landroidx/media3/ui/PlayerControlView;->settingsButton:Landroid/view/View;

    invoke-direct {p0, v0, v1}, Landroidx/media3/ui/PlayerControlView;->updateButton(ZLandroid/view/View;)V

    .line 1498
    return-void
.end method

.method private updateSettingsWindowSize()V
    .locals 7

    .line 1501
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->settingsView:Landroidx/recyclerview/widget/RecyclerView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Landroidx/recyclerview/widget/RecyclerView;->measure(II)V

    .line 1503
    invoke-virtual {p0}, Landroidx/media3/ui/PlayerControlView;->getWidth()I

    move-result v0

    iget v1, p0, Landroidx/media3/ui/PlayerControlView;->settingsWindowMargin:I

    mul-int/lit8 v1, v1, 0x2

    sub-int/2addr v0, v1

    .line 1504
    .local v0, "maxWidth":I
    iget-object v1, p0, Landroidx/media3/ui/PlayerControlView;->settingsView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView;->getMeasuredWidth()I

    move-result v1

    .line 1505
    .local v1, "itemWidth":I
    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 1506
    .local v2, "width":I
    iget-object v3, p0, Landroidx/media3/ui/PlayerControlView;->settingsWindow:Landroid/widget/PopupWindow;

    invoke-virtual {v3, v2}, Landroid/widget/PopupWindow;->setWidth(I)V

    .line 1508
    invoke-virtual {p0}, Landroidx/media3/ui/PlayerControlView;->getHeight()I

    move-result v3

    iget v4, p0, Landroidx/media3/ui/PlayerControlView;->settingsWindowMargin:I

    mul-int/lit8 v4, v4, 0x2

    sub-int/2addr v3, v4

    .line 1509
    .local v3, "maxHeight":I
    iget-object v4, p0, Landroidx/media3/ui/PlayerControlView;->settingsView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v4}, Landroidx/recyclerview/widget/RecyclerView;->getMeasuredHeight()I

    move-result v4

    .line 1510
    .local v4, "totalHeight":I
    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 1511
    .local v5, "height":I
    iget-object v6, p0, Landroidx/media3/ui/PlayerControlView;->settingsWindow:Landroid/widget/PopupWindow;

    invoke-virtual {v6, v5}, Landroid/widget/PopupWindow;->setHeight(I)V

    .line 1512
    return-void
.end method

.method private updateShuffleButton()V
    .locals 3

    .line 1292
    invoke-virtual {p0}, Landroidx/media3/ui/PlayerControlView;->isVisible()Z

    move-result v0

    if-eqz v0, :cond_6

    iget-boolean v0, p0, Landroidx/media3/ui/PlayerControlView;->isAttachedToWindow:Z

    if-eqz v0, :cond_6

    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->shuffleButton:Landroid/widget/ImageView;

    if-nez v0, :cond_0

    goto :goto_4

    .line 1296
    :cond_0
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->player:Landroidx/media3/common/Player;

    .line 1297
    .local v0, "player":Landroidx/media3/common/Player;
    iget-object v1, p0, Landroidx/media3/ui/PlayerControlView;->controlViewLayoutManager:Landroidx/media3/ui/PlayerControlViewLayoutManager;

    iget-object v2, p0, Landroidx/media3/ui/PlayerControlView;->shuffleButton:Landroid/widget/ImageView;

    invoke-virtual {v1, v2}, Landroidx/media3/ui/PlayerControlViewLayoutManager;->getShowButton(Landroid/view/View;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_1

    .line 1298
    iget-object v1, p0, Landroidx/media3/ui/PlayerControlView;->shuffleButton:Landroid/widget/ImageView;

    invoke-direct {p0, v2, v1}, Landroidx/media3/ui/PlayerControlView;->updateButton(ZLandroid/view/View;)V

    goto :goto_3

    .line 1299
    :cond_1
    if-eqz v0, :cond_5

    const/16 v1, 0xe

    invoke-interface {v0, v1}, Landroidx/media3/common/Player;->isCommandAvailable(I)Z

    move-result v1

    if-nez v1, :cond_2

    goto :goto_2

    .line 1304
    :cond_2
    const/4 v1, 0x1

    iget-object v2, p0, Landroidx/media3/ui/PlayerControlView;->shuffleButton:Landroid/widget/ImageView;

    invoke-direct {p0, v1, v2}, Landroidx/media3/ui/PlayerControlView;->updateButton(ZLandroid/view/View;)V

    .line 1305
    iget-object v1, p0, Landroidx/media3/ui/PlayerControlView;->shuffleButton:Landroid/widget/ImageView;

    .line 1306
    invoke-interface {v0}, Landroidx/media3/common/Player;->getShuffleModeEnabled()Z

    move-result v2

    if-eqz v2, :cond_3

    iget-object v2, p0, Landroidx/media3/ui/PlayerControlView;->shuffleOnButtonDrawable:Landroid/graphics/drawable/Drawable;

    goto :goto_0

    :cond_3
    iget-object v2, p0, Landroidx/media3/ui/PlayerControlView;->shuffleOffButtonDrawable:Landroid/graphics/drawable/Drawable;

    .line 1305
    :goto_0
    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1307
    iget-object v1, p0, Landroidx/media3/ui/PlayerControlView;->shuffleButton:Landroid/widget/ImageView;

    .line 1308
    invoke-interface {v0}, Landroidx/media3/common/Player;->getShuffleModeEnabled()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 1309
    iget-object v2, p0, Landroidx/media3/ui/PlayerControlView;->shuffleOnContentDescription:Ljava/lang/String;

    goto :goto_1

    .line 1310
    :cond_4
    iget-object v2, p0, Landroidx/media3/ui/PlayerControlView;->shuffleOffContentDescription:Ljava/lang/String;

    .line 1307
    :goto_1
    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    goto :goto_3

    .line 1300
    :cond_5
    :goto_2
    iget-object v1, p0, Landroidx/media3/ui/PlayerControlView;->shuffleButton:Landroid/widget/ImageView;

    invoke-direct {p0, v2, v1}, Landroidx/media3/ui/PlayerControlView;->updateButton(ZLandroid/view/View;)V

    .line 1301
    iget-object v1, p0, Landroidx/media3/ui/PlayerControlView;->shuffleButton:Landroid/widget/ImageView;

    iget-object v2, p0, Landroidx/media3/ui/PlayerControlView;->shuffleOffButtonDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1302
    iget-object v1, p0, Landroidx/media3/ui/PlayerControlView;->shuffleButton:Landroid/widget/ImageView;

    iget-object v2, p0, Landroidx/media3/ui/PlayerControlView;->shuffleOffContentDescription:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 1312
    :goto_3
    return-void

    .line 1293
    .end local v0    # "player":Landroidx/media3/common/Player;
    :cond_6
    :goto_4
    return-void
.end method

.method private updateTimeline()V
    .locals 27

    .line 1362
    move-object/from16 v0, p0

    iget-object v1, v0, Landroidx/media3/ui/PlayerControlView;->player:Landroidx/media3/common/Player;

    .line 1363
    .local v1, "player":Landroidx/media3/common/Player;
    if-nez v1, :cond_0

    .line 1364
    return-void

    .line 1366
    :cond_0
    iget-boolean v2, v0, Landroidx/media3/ui/PlayerControlView;->showMultiWindowTimeBar:Z

    const/4 v4, 0x1

    if-eqz v2, :cond_1

    iget-object v2, v0, Landroidx/media3/ui/PlayerControlView;->window:Landroidx/media3/common/Timeline$Window;

    invoke-static {v1, v2}, Landroidx/media3/ui/PlayerControlView;->canShowMultiWindowTimeBar(Landroidx/media3/common/Player;Landroidx/media3/common/Timeline$Window;)Z

    move-result v2

    if-eqz v2, :cond_1

    move v2, v4

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    iput-boolean v2, v0, Landroidx/media3/ui/PlayerControlView;->multiWindowTimeBar:Z

    .line 1367
    const-wide/16 v5, 0x0

    iput-wide v5, v0, Landroidx/media3/ui/PlayerControlView;->currentWindowOffset:J

    .line 1368
    const-wide/16 v7, 0x0

    .line 1369
    .local v7, "durationUs":J
    const/4 v2, 0x0

    .line 1371
    .local v2, "adGroupCount":I
    const/16 v9, 0x11

    invoke-interface {v1, v9}, Landroidx/media3/common/Player;->isCommandAvailable(I)Z

    move-result v9

    if-eqz v9, :cond_2

    .line 1372
    invoke-interface {v1}, Landroidx/media3/common/Player;->getCurrentTimeline()Landroidx/media3/common/Timeline;

    move-result-object v9

    goto :goto_1

    .line 1373
    :cond_2
    sget-object v9, Landroidx/media3/common/Timeline;->EMPTY:Landroidx/media3/common/Timeline;

    :goto_1
    nop

    .line 1374
    .local v9, "timeline":Landroidx/media3/common/Timeline;
    invoke-virtual {v9}, Landroidx/media3/common/Timeline;->isEmpty()Z

    move-result v10

    const-wide v11, -0x7fffffffffffffffL    # -4.9E-324

    if-nez v10, :cond_10

    .line 1375
    invoke-interface {v1}, Landroidx/media3/common/Player;->getCurrentMediaItemIndex()I

    move-result v10

    .line 1376
    .local v10, "currentWindowIndex":I
    iget-boolean v13, v0, Landroidx/media3/ui/PlayerControlView;->multiWindowTimeBar:Z

    if-eqz v13, :cond_3

    const/4 v13, 0x0

    goto :goto_2

    :cond_3
    move v13, v10

    .line 1377
    .local v13, "firstWindowIndex":I
    :goto_2
    iget-boolean v14, v0, Landroidx/media3/ui/PlayerControlView;->multiWindowTimeBar:Z

    if-eqz v14, :cond_4

    invoke-virtual {v9}, Landroidx/media3/common/Timeline;->getWindowCount()I

    move-result v14

    sub-int/2addr v14, v4

    goto :goto_3

    :cond_4
    move v14, v10

    .line 1378
    .local v14, "lastWindowIndex":I
    :goto_3
    move v15, v13

    .local v15, "i":I
    :goto_4
    if-gt v15, v14, :cond_e

    .line 1379
    if-ne v15, v10, :cond_5

    .line 1380
    invoke-static {v7, v8}, Landroidx/media3/common/util/Util;->usToMs(J)J

    move-result-wide v5

    iput-wide v5, v0, Landroidx/media3/ui/PlayerControlView;->currentWindowOffset:J

    .line 1382
    :cond_5
    iget-object v5, v0, Landroidx/media3/ui/PlayerControlView;->window:Landroidx/media3/common/Timeline$Window;

    invoke-virtual {v9, v15, v5}, Landroidx/media3/common/Timeline;->getWindow(ILandroidx/media3/common/Timeline$Window;)Landroidx/media3/common/Timeline$Window;

    .line 1383
    iget-object v5, v0, Landroidx/media3/ui/PlayerControlView;->window:Landroidx/media3/common/Timeline$Window;

    iget-wide v5, v5, Landroidx/media3/common/Timeline$Window;->durationUs:J

    cmp-long v5, v5, v11

    if-nez v5, :cond_6

    .line 1384
    iget-boolean v5, v0, Landroidx/media3/ui/PlayerControlView;->multiWindowTimeBar:Z

    xor-int/2addr v4, v5

    invoke-static {v4}, Landroidx/media3/common/util/Assertions;->checkState(Z)V

    .line 1385
    move-object/from16 v22, v9

    goto/16 :goto_b

    .line 1387
    :cond_6
    iget-object v5, v0, Landroidx/media3/ui/PlayerControlView;->window:Landroidx/media3/common/Timeline$Window;

    iget v5, v5, Landroidx/media3/common/Timeline$Window;->firstPeriodIndex:I

    .local v5, "j":I
    :goto_5
    iget-object v6, v0, Landroidx/media3/ui/PlayerControlView;->window:Landroidx/media3/common/Timeline$Window;

    iget v6, v6, Landroidx/media3/common/Timeline$Window;->lastPeriodIndex:I

    if-gt v5, v6, :cond_d

    .line 1388
    iget-object v6, v0, Landroidx/media3/ui/PlayerControlView;->period:Landroidx/media3/common/Timeline$Period;

    invoke-virtual {v9, v5, v6}, Landroidx/media3/common/Timeline;->getPeriod(ILandroidx/media3/common/Timeline$Period;)Landroidx/media3/common/Timeline$Period;

    .line 1389
    iget-object v6, v0, Landroidx/media3/ui/PlayerControlView;->period:Landroidx/media3/common/Timeline$Period;

    invoke-virtual {v6}, Landroidx/media3/common/Timeline$Period;->getRemovedAdGroupCount()I

    move-result v6

    .line 1390
    .local v6, "removedGroups":I
    iget-object v4, v0, Landroidx/media3/ui/PlayerControlView;->period:Landroidx/media3/common/Timeline$Period;

    invoke-virtual {v4}, Landroidx/media3/common/Timeline$Period;->getAdGroupCount()I

    move-result v4

    .line 1391
    .local v4, "totalGroups":I
    move/from16 v18, v6

    move/from16 v3, v18

    .local v3, "adGroupIndex":I
    :goto_6
    if-ge v3, v4, :cond_c

    .line 1392
    iget-object v11, v0, Landroidx/media3/ui/PlayerControlView;->period:Landroidx/media3/common/Timeline$Period;

    invoke-virtual {v11, v3}, Landroidx/media3/common/Timeline$Period;->getAdGroupTimeUs(I)J

    move-result-wide v11

    .line 1393
    .local v11, "adGroupTimeInPeriodUs":J
    const-wide/high16 v21, -0x8000000000000000L

    cmp-long v21, v11, v21

    if-nez v21, :cond_8

    .line 1394
    move/from16 v21, v4

    .end local v4    # "totalGroups":I
    .local v21, "totalGroups":I
    iget-object v4, v0, Landroidx/media3/ui/PlayerControlView;->period:Landroidx/media3/common/Timeline$Period;

    move-object/from16 v22, v9

    move/from16 v23, v10

    .end local v9    # "timeline":Landroidx/media3/common/Timeline;
    .end local v10    # "currentWindowIndex":I
    .local v22, "timeline":Landroidx/media3/common/Timeline;
    .local v23, "currentWindowIndex":I
    iget-wide v9, v4, Landroidx/media3/common/Timeline$Period;->durationUs:J

    const-wide v19, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v4, v9, v19

    if-nez v4, :cond_7

    .line 1396
    move/from16 v24, v6

    const-wide/16 v16, 0x0

    goto :goto_a

    .line 1398
    :cond_7
    iget-object v4, v0, Landroidx/media3/ui/PlayerControlView;->period:Landroidx/media3/common/Timeline$Period;

    iget-wide v11, v4, Landroidx/media3/common/Timeline$Period;->durationUs:J

    goto :goto_7

    .line 1393
    .end local v21    # "totalGroups":I
    .end local v22    # "timeline":Landroidx/media3/common/Timeline;
    .end local v23    # "currentWindowIndex":I
    .restart local v4    # "totalGroups":I
    .restart local v9    # "timeline":Landroidx/media3/common/Timeline;
    .restart local v10    # "currentWindowIndex":I
    :cond_8
    move/from16 v21, v4

    move-object/from16 v22, v9

    move/from16 v23, v10

    .line 1400
    .end local v4    # "totalGroups":I
    .end local v9    # "timeline":Landroidx/media3/common/Timeline;
    .end local v10    # "currentWindowIndex":I
    .restart local v21    # "totalGroups":I
    .restart local v22    # "timeline":Landroidx/media3/common/Timeline;
    .restart local v23    # "currentWindowIndex":I
    :goto_7
    iget-object v4, v0, Landroidx/media3/ui/PlayerControlView;->period:Landroidx/media3/common/Timeline$Period;

    invoke-virtual {v4}, Landroidx/media3/common/Timeline$Period;->getPositionInWindowUs()J

    move-result-wide v9

    add-long/2addr v9, v11

    .line 1401
    .local v9, "adGroupTimeInWindowUs":J
    const-wide/16 v16, 0x0

    cmp-long v4, v9, v16

    if-ltz v4, :cond_b

    .line 1402
    iget-object v4, v0, Landroidx/media3/ui/PlayerControlView;->adGroupTimesMs:[J

    array-length v4, v4

    if-ne v2, v4, :cond_a

    .line 1403
    iget-object v4, v0, Landroidx/media3/ui/PlayerControlView;->adGroupTimesMs:[J

    array-length v4, v4

    if-nez v4, :cond_9

    const/4 v4, 0x1

    goto :goto_8

    :cond_9
    iget-object v4, v0, Landroidx/media3/ui/PlayerControlView;->adGroupTimesMs:[J

    array-length v4, v4

    mul-int/lit8 v4, v4, 0x2

    .line 1404
    .local v4, "newLength":I
    :goto_8
    move/from16 v24, v6

    .end local v6    # "removedGroups":I
    .local v24, "removedGroups":I
    iget-object v6, v0, Landroidx/media3/ui/PlayerControlView;->adGroupTimesMs:[J

    invoke-static {v6, v4}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object v6

    iput-object v6, v0, Landroidx/media3/ui/PlayerControlView;->adGroupTimesMs:[J

    .line 1405
    iget-object v6, v0, Landroidx/media3/ui/PlayerControlView;->playedAdGroups:[Z

    invoke-static {v6, v4}, Ljava/util/Arrays;->copyOf([ZI)[Z

    move-result-object v6

    iput-object v6, v0, Landroidx/media3/ui/PlayerControlView;->playedAdGroups:[Z

    goto :goto_9

    .line 1402
    .end local v4    # "newLength":I
    .end local v24    # "removedGroups":I
    .restart local v6    # "removedGroups":I
    :cond_a
    move/from16 v24, v6

    .line 1407
    .end local v6    # "removedGroups":I
    .restart local v24    # "removedGroups":I
    :goto_9
    iget-object v4, v0, Landroidx/media3/ui/PlayerControlView;->adGroupTimesMs:[J

    add-long v25, v7, v9

    invoke-static/range {v25 .. v26}, Landroidx/media3/common/util/Util;->usToMs(J)J

    move-result-wide v25

    aput-wide v25, v4, v2

    .line 1408
    iget-object v4, v0, Landroidx/media3/ui/PlayerControlView;->playedAdGroups:[Z

    iget-object v6, v0, Landroidx/media3/ui/PlayerControlView;->period:Landroidx/media3/common/Timeline$Period;

    invoke-virtual {v6, v3}, Landroidx/media3/common/Timeline$Period;->hasPlayedAdGroup(I)Z

    move-result v6

    aput-boolean v6, v4, v2

    .line 1409
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    .line 1401
    .end local v24    # "removedGroups":I
    .restart local v6    # "removedGroups":I
    :cond_b
    move/from16 v24, v6

    .line 1391
    .end local v6    # "removedGroups":I
    .end local v9    # "adGroupTimeInWindowUs":J
    .end local v11    # "adGroupTimeInPeriodUs":J
    .restart local v24    # "removedGroups":I
    :goto_a
    add-int/lit8 v3, v3, 0x1

    move/from16 v4, v21

    move-object/from16 v9, v22

    move/from16 v10, v23

    move/from16 v6, v24

    const-wide v11, -0x7fffffffffffffffL    # -4.9E-324

    goto/16 :goto_6

    .end local v21    # "totalGroups":I
    .end local v22    # "timeline":Landroidx/media3/common/Timeline;
    .end local v23    # "currentWindowIndex":I
    .end local v24    # "removedGroups":I
    .local v4, "totalGroups":I
    .restart local v6    # "removedGroups":I
    .local v9, "timeline":Landroidx/media3/common/Timeline;
    .restart local v10    # "currentWindowIndex":I
    :cond_c
    move/from16 v21, v4

    move/from16 v24, v6

    move-object/from16 v22, v9

    move/from16 v23, v10

    const-wide/16 v16, 0x0

    .line 1387
    .end local v3    # "adGroupIndex":I
    .end local v4    # "totalGroups":I
    .end local v6    # "removedGroups":I
    .end local v9    # "timeline":Landroidx/media3/common/Timeline;
    .end local v10    # "currentWindowIndex":I
    .restart local v22    # "timeline":Landroidx/media3/common/Timeline;
    .restart local v23    # "currentWindowIndex":I
    add-int/lit8 v5, v5, 0x1

    const/4 v4, 0x1

    const-wide v11, -0x7fffffffffffffffL    # -4.9E-324

    goto/16 :goto_5

    .end local v22    # "timeline":Landroidx/media3/common/Timeline;
    .end local v23    # "currentWindowIndex":I
    .restart local v9    # "timeline":Landroidx/media3/common/Timeline;
    .restart local v10    # "currentWindowIndex":I
    :cond_d
    move-object/from16 v22, v9

    move/from16 v23, v10

    const-wide/16 v16, 0x0

    .line 1413
    .end local v5    # "j":I
    .end local v9    # "timeline":Landroidx/media3/common/Timeline;
    .end local v10    # "currentWindowIndex":I
    .restart local v22    # "timeline":Landroidx/media3/common/Timeline;
    .restart local v23    # "currentWindowIndex":I
    iget-object v3, v0, Landroidx/media3/ui/PlayerControlView;->window:Landroidx/media3/common/Timeline$Window;

    iget-wide v3, v3, Landroidx/media3/common/Timeline$Window;->durationUs:J

    add-long/2addr v7, v3

    .line 1378
    add-int/lit8 v15, v15, 0x1

    move-wide/from16 v5, v16

    const/4 v4, 0x1

    const-wide v11, -0x7fffffffffffffffL    # -4.9E-324

    goto/16 :goto_4

    .end local v22    # "timeline":Landroidx/media3/common/Timeline;
    .end local v23    # "currentWindowIndex":I
    .restart local v9    # "timeline":Landroidx/media3/common/Timeline;
    .restart local v10    # "currentWindowIndex":I
    :cond_e
    move-object/from16 v22, v9

    move/from16 v23, v10

    .line 1415
    .end local v9    # "timeline":Landroidx/media3/common/Timeline;
    .end local v10    # "currentWindowIndex":I
    .end local v13    # "firstWindowIndex":I
    .end local v14    # "lastWindowIndex":I
    .end local v15    # "i":I
    .restart local v22    # "timeline":Landroidx/media3/common/Timeline;
    :cond_f
    :goto_b
    goto :goto_c

    .end local v22    # "timeline":Landroidx/media3/common/Timeline;
    .restart local v9    # "timeline":Landroidx/media3/common/Timeline;
    :cond_10
    move-object/from16 v22, v9

    .end local v9    # "timeline":Landroidx/media3/common/Timeline;
    .restart local v22    # "timeline":Landroidx/media3/common/Timeline;
    const/16 v3, 0x10

    invoke-interface {v1, v3}, Landroidx/media3/common/Player;->isCommandAvailable(I)Z

    move-result v3

    if-eqz v3, :cond_f

    .line 1416
    invoke-interface {v1}, Landroidx/media3/common/Player;->getContentDuration()J

    move-result-wide v3

    .line 1417
    .local v3, "playerDurationMs":J
    const-wide v5, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v5, v3, v5

    if-eqz v5, :cond_11

    .line 1418
    invoke-static {v3, v4}, Landroidx/media3/common/util/Util;->msToUs(J)J

    move-result-wide v7

    .line 1421
    .end local v3    # "playerDurationMs":J
    :cond_11
    :goto_c
    invoke-static {v7, v8}, Landroidx/media3/common/util/Util;->usToMs(J)J

    move-result-wide v3

    .line 1422
    .local v3, "durationMs":J
    iget-object v5, v0, Landroidx/media3/ui/PlayerControlView;->durationView:Landroid/widget/TextView;

    if-eqz v5, :cond_12

    .line 1423
    iget-object v5, v0, Landroidx/media3/ui/PlayerControlView;->durationView:Landroid/widget/TextView;

    iget-object v6, v0, Landroidx/media3/ui/PlayerControlView;->formatBuilder:Ljava/lang/StringBuilder;

    iget-object v9, v0, Landroidx/media3/ui/PlayerControlView;->formatter:Ljava/util/Formatter;

    invoke-static {v6, v9, v3, v4}, Landroidx/media3/common/util/Util;->getStringForTime(Ljava/lang/StringBuilder;Ljava/util/Formatter;J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1425
    :cond_12
    iget-object v5, v0, Landroidx/media3/ui/PlayerControlView;->timeBar:Landroidx/media3/ui/TimeBar;

    if-eqz v5, :cond_14

    .line 1426
    iget-object v5, v0, Landroidx/media3/ui/PlayerControlView;->timeBar:Landroidx/media3/ui/TimeBar;

    invoke-interface {v5, v3, v4}, Landroidx/media3/ui/TimeBar;->setDuration(J)V

    .line 1427
    iget-object v5, v0, Landroidx/media3/ui/PlayerControlView;->extraAdGroupTimesMs:[J

    array-length v5, v5

    .line 1428
    .local v5, "extraAdGroupCount":I
    add-int v6, v2, v5

    .line 1429
    .local v6, "totalAdGroupCount":I
    iget-object v9, v0, Landroidx/media3/ui/PlayerControlView;->adGroupTimesMs:[J

    array-length v9, v9

    if-le v6, v9, :cond_13

    .line 1430
    iget-object v9, v0, Landroidx/media3/ui/PlayerControlView;->adGroupTimesMs:[J

    invoke-static {v9, v6}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object v9

    iput-object v9, v0, Landroidx/media3/ui/PlayerControlView;->adGroupTimesMs:[J

    .line 1431
    iget-object v9, v0, Landroidx/media3/ui/PlayerControlView;->playedAdGroups:[Z

    invoke-static {v9, v6}, Ljava/util/Arrays;->copyOf([ZI)[Z

    move-result-object v9

    iput-object v9, v0, Landroidx/media3/ui/PlayerControlView;->playedAdGroups:[Z

    .line 1433
    :cond_13
    iget-object v9, v0, Landroidx/media3/ui/PlayerControlView;->extraAdGroupTimesMs:[J

    iget-object v10, v0, Landroidx/media3/ui/PlayerControlView;->adGroupTimesMs:[J

    const/4 v11, 0x0

    invoke-static {v9, v11, v10, v2, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1434
    iget-object v9, v0, Landroidx/media3/ui/PlayerControlView;->extraPlayedAdGroups:[Z

    iget-object v10, v0, Landroidx/media3/ui/PlayerControlView;->playedAdGroups:[Z

    invoke-static {v9, v11, v10, v2, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1435
    iget-object v9, v0, Landroidx/media3/ui/PlayerControlView;->timeBar:Landroidx/media3/ui/TimeBar;

    iget-object v10, v0, Landroidx/media3/ui/PlayerControlView;->adGroupTimesMs:[J

    iget-object v11, v0, Landroidx/media3/ui/PlayerControlView;->playedAdGroups:[Z

    invoke-interface {v9, v10, v11, v6}, Landroidx/media3/ui/TimeBar;->setAdGroupTimesMs([J[ZI)V

    .line 1437
    .end local v5    # "extraAdGroupCount":I
    .end local v6    # "totalAdGroupCount":I
    :cond_14
    invoke-direct/range {p0 .. p0}, Landroidx/media3/ui/PlayerControlView;->updateProgress()V

    .line 1438
    return-void
.end method

.method private updateTrackLists()V
    .locals 2

    .line 1315
    invoke-direct {p0}, Landroidx/media3/ui/PlayerControlView;->initTrackSelectionAdapter()V

    .line 1316
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->textTrackSelectionAdapter:Landroidx/media3/ui/PlayerControlView$TextTrackSelectionAdapter;

    invoke-virtual {v0}, Landroidx/media3/ui/PlayerControlView$TextTrackSelectionAdapter;->getItemCount()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Landroidx/media3/ui/PlayerControlView;->subtitleButton:Landroid/widget/ImageView;

    invoke-direct {p0, v0, v1}, Landroidx/media3/ui/PlayerControlView;->updateButton(ZLandroid/view/View;)V

    .line 1317
    invoke-direct {p0}, Landroidx/media3/ui/PlayerControlView;->updateSettingsButton()V

    .line 1318
    return-void
.end method


# virtual methods
.method public addVisibilityListener(Landroidx/media3/ui/PlayerControlView$VisibilityListener;)V
    .locals 1
    .param p1, "listener"    # Landroidx/media3/ui/PlayerControlView$VisibilityListener;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 897
    invoke-static {p1}, Landroidx/media3/common/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 898
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->visibilityListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    .line 899
    return-void
.end method

.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 1
    .param p1, "event"    # Landroid/view/KeyEvent;

    .line 1651
    invoke-virtual {p0, p1}, Landroidx/media3/ui/PlayerControlView;->dispatchMediaKeyEvent(Landroid/view/KeyEvent;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public dispatchMediaKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 4
    .param p1, "event"    # Landroid/view/KeyEvent;

    .line 1662
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    .line 1663
    .local v0, "keyCode":I
    iget-object v1, p0, Landroidx/media3/ui/PlayerControlView;->player:Landroidx/media3/common/Player;

    .line 1664
    .local v1, "player":Landroidx/media3/common/Player;
    if-eqz v1, :cond_4

    invoke-static {v0}, Landroidx/media3/ui/PlayerControlView;->isHandledMediaKey(I)Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_1

    .line 1667
    :cond_0
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v2

    if-nez v2, :cond_3

    .line 1668
    const/16 v2, 0x5a

    if-ne v0, v2, :cond_1

    .line 1669
    invoke-interface {v1}, Landroidx/media3/common/Player;->getPlaybackState()I

    move-result v2

    const/4 v3, 0x4

    if-eq v2, v3, :cond_3

    .line 1670
    const/16 v2, 0xc

    invoke-interface {v1, v2}, Landroidx/media3/common/Player;->isCommandAvailable(I)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 1671
    invoke-interface {v1}, Landroidx/media3/common/Player;->seekForward()V

    goto :goto_0

    .line 1673
    :cond_1
    const/16 v2, 0x59

    if-ne v0, v2, :cond_2

    .line 1674
    const/16 v2, 0xb

    invoke-interface {v1, v2}, Landroidx/media3/common/Player;->isCommandAvailable(I)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 1675
    invoke-interface {v1}, Landroidx/media3/common/Player;->seekBack()V

    goto :goto_0

    .line 1676
    :cond_2
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v2

    if-nez v2, :cond_3

    .line 1677
    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    .line 1686
    :sswitch_0
    invoke-static {v1}, Landroidx/media3/common/util/Util;->handlePauseButtonAction(Landroidx/media3/common/Player;)Z

    .line 1687
    goto :goto_0

    .line 1683
    :sswitch_1
    invoke-static {v1}, Landroidx/media3/common/util/Util;->handlePlayButtonAction(Landroidx/media3/common/Player;)Z

    .line 1684
    goto :goto_0

    .line 1694
    :sswitch_2
    const/4 v2, 0x7

    invoke-interface {v1, v2}, Landroidx/media3/common/Player;->isCommandAvailable(I)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 1695
    invoke-interface {v1}, Landroidx/media3/common/Player;->seekToPrevious()V

    goto :goto_0

    .line 1689
    :sswitch_3
    const/16 v2, 0x9

    invoke-interface {v1, v2}, Landroidx/media3/common/Player;->isCommandAvailable(I)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 1690
    invoke-interface {v1}, Landroidx/media3/common/Player;->seekToNext()V

    goto :goto_0

    .line 1680
    :sswitch_4
    iget-boolean v2, p0, Landroidx/media3/ui/PlayerControlView;->showPlayButtonIfSuppressed:Z

    invoke-static {v1, v2}, Landroidx/media3/common/util/Util;->handlePlayPauseButtonAction(Landroidx/media3/common/Player;Z)Z

    .line 1681
    nop

    .line 1703
    :cond_3
    :goto_0
    const/4 v2, 0x1

    return v2

    .line 1665
    :cond_4
    :goto_1
    const/4 v2, 0x0

    return v2

    nop

    :sswitch_data_0
    .sparse-switch
        0x4f -> :sswitch_4
        0x55 -> :sswitch_4
        0x57 -> :sswitch_3
        0x58 -> :sswitch_2
        0x7e -> :sswitch_1
        0x7f -> :sswitch_0
    .end sparse-switch
.end method

.method public getPlayer()Landroidx/media3/common/Player;
    .locals 1

    .line 813
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->player:Landroidx/media3/common/Player;

    return-object v0
.end method

.method public getRepeatToggleModes()I
    .locals 1

    .line 993
    iget v0, p0, Landroidx/media3/ui/PlayerControlView;->repeatToggleModes:I

    return v0
.end method

.method public getShowShuffleButton()Z
    .locals 2

    .line 1023
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->controlViewLayoutManager:Landroidx/media3/ui/PlayerControlViewLayoutManager;

    iget-object v1, p0, Landroidx/media3/ui/PlayerControlView;->shuffleButton:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroidx/media3/ui/PlayerControlViewLayoutManager;->getShowButton(Landroid/view/View;)Z

    move-result v0

    return v0
.end method

.method public getShowSubtitleButton()Z
    .locals 2

    .line 1038
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->controlViewLayoutManager:Landroidx/media3/ui/PlayerControlViewLayoutManager;

    iget-object v1, p0, Landroidx/media3/ui/PlayerControlView;->subtitleButton:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroidx/media3/ui/PlayerControlViewLayoutManager;->getShowButton(Landroid/view/View;)Z

    move-result v0

    return v0
.end method

.method public getShowTimeoutMs()I
    .locals 1

    .line 970
    iget v0, p0, Landroidx/media3/ui/PlayerControlView;->showTimeoutMs:I

    return v0
.end method

.method public getShowVrButton()Z
    .locals 2

    .line 1052
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->controlViewLayoutManager:Landroidx/media3/ui/PlayerControlViewLayoutManager;

    iget-object v1, p0, Landroidx/media3/ui/PlayerControlView;->vrButton:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroidx/media3/ui/PlayerControlViewLayoutManager;->getShowButton(Landroid/view/View;)Z

    move-result v0

    return v0
.end method

.method public hide()V
    .locals 1

    .line 1131
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->controlViewLayoutManager:Landroidx/media3/ui/PlayerControlViewLayoutManager;

    invoke-virtual {v0}, Landroidx/media3/ui/PlayerControlViewLayoutManager;->hide()V

    .line 1132
    return-void
.end method

.method public hideImmediately()V
    .locals 1

    .line 1136
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->controlViewLayoutManager:Landroidx/media3/ui/PlayerControlViewLayoutManager;

    invoke-virtual {v0}, Landroidx/media3/ui/PlayerControlViewLayoutManager;->hideImmediately()V

    .line 1137
    return-void
.end method

.method public isAnimationEnabled()Z
    .locals 1

    .line 1087
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->controlViewLayoutManager:Landroidx/media3/ui/PlayerControlViewLayoutManager;

    invoke-virtual {v0}, Landroidx/media3/ui/PlayerControlViewLayoutManager;->isAnimationEnabled()Z

    move-result v0

    return v0
.end method

.method public isFullyVisible()Z
    .locals 1

    .line 1141
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->controlViewLayoutManager:Landroidx/media3/ui/PlayerControlViewLayoutManager;

    invoke-virtual {v0}, Landroidx/media3/ui/PlayerControlViewLayoutManager;->isFullyVisible()Z

    move-result v0

    return v0
.end method

.method public isVisible()Z
    .locals 1

    .line 1146
    invoke-virtual {p0}, Landroidx/media3/ui/PlayerControlView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method notifyOnVisibilityChange()V
    .locals 3

    .line 1151
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->visibilityListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/media3/ui/PlayerControlView$VisibilityListener;

    .line 1152
    .local v1, "visibilityListener":Landroidx/media3/ui/PlayerControlView$VisibilityListener;
    invoke-virtual {p0}, Landroidx/media3/ui/PlayerControlView;->getVisibility()I

    move-result v2

    invoke-interface {v1, v2}, Landroidx/media3/ui/PlayerControlView$VisibilityListener;->onVisibilityChange(I)V

    .line 1153
    .end local v1    # "visibilityListener":Landroidx/media3/ui/PlayerControlView$VisibilityListener;
    goto :goto_0

    .line 1154
    :cond_0
    return-void
.end method

.method public onAttachedToWindow()V
    .locals 1

    .line 1631
    invoke-super {p0}, Landroid/widget/FrameLayout;->onAttachedToWindow()V

    .line 1632
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->controlViewLayoutManager:Landroidx/media3/ui/PlayerControlViewLayoutManager;

    invoke-virtual {v0}, Landroidx/media3/ui/PlayerControlViewLayoutManager;->onAttachedToWindow()V

    .line 1633
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/media3/ui/PlayerControlView;->isAttachedToWindow:Z

    .line 1634
    invoke-virtual {p0}, Landroidx/media3/ui/PlayerControlView;->isFullyVisible()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1635
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->controlViewLayoutManager:Landroidx/media3/ui/PlayerControlViewLayoutManager;

    invoke-virtual {v0}, Landroidx/media3/ui/PlayerControlViewLayoutManager;->resetHideCallbacks()V

    .line 1637
    :cond_0
    invoke-virtual {p0}, Landroidx/media3/ui/PlayerControlView;->updateAll()V

    .line 1638
    return-void
.end method

.method public onDetachedFromWindow()V
    .locals 1

    .line 1642
    invoke-super {p0}, Landroid/widget/FrameLayout;->onDetachedFromWindow()V

    .line 1643
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->controlViewLayoutManager:Landroidx/media3/ui/PlayerControlViewLayoutManager;

    invoke-virtual {v0}, Landroidx/media3/ui/PlayerControlViewLayoutManager;->onDetachedFromWindow()V

    .line 1644
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroidx/media3/ui/PlayerControlView;->isAttachedToWindow:Z

    .line 1645
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->updateProgressAction:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Landroidx/media3/ui/PlayerControlView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 1646
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->controlViewLayoutManager:Landroidx/media3/ui/PlayerControlViewLayoutManager;

    invoke-virtual {v0}, Landroidx/media3/ui/PlayerControlViewLayoutManager;->removeHideCallbacks()V

    .line 1647
    return-void
.end method

.method protected onLayout(ZIIII)V
    .locals 6
    .param p1, "changed"    # Z
    .param p2, "left"    # I
    .param p3, "top"    # I
    .param p4, "right"    # I
    .param p5, "bottom"    # I

    .line 1708
    invoke-super/range {p0 .. p5}, Landroid/widget/FrameLayout;->onLayout(ZIIII)V

    .line 1709
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->controlViewLayoutManager:Landroidx/media3/ui/PlayerControlViewLayoutManager;

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Landroidx/media3/ui/PlayerControlViewLayoutManager;->onLayout(ZIIII)V

    .line 1710
    return-void
.end method

.method public removeVisibilityListener(Landroidx/media3/ui/PlayerControlView$VisibilityListener;)V
    .locals 1
    .param p1, "listener"    # Landroidx/media3/ui/PlayerControlView$VisibilityListener;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 910
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->visibilityListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    .line 911
    return-void
.end method

.method requestPlayPauseFocus()V
    .locals 1

    .line 1537
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->playPauseButton:Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    .line 1538
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->playPauseButton:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->requestFocus()Z

    .line 1540
    :cond_0
    return-void
.end method

.method public setAnimationEnabled(Z)V
    .locals 1
    .param p1, "animationEnabled"    # Z

    .line 1082
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->controlViewLayoutManager:Landroidx/media3/ui/PlayerControlViewLayoutManager;

    invoke-virtual {v0, p1}, Landroidx/media3/ui/PlayerControlViewLayoutManager;->setAnimationEnabled(Z)V

    .line 1083
    return-void
.end method

.method public setExtraAdGroupMarkers([J[Z)V
    .locals 3
    .param p1, "extraAdGroupTimesMs"    # [J
    .param p2, "extraPlayedAdGroups"    # [Z

    .line 876
    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 877
    new-array v1, v0, [J

    iput-object v1, p0, Landroidx/media3/ui/PlayerControlView;->extraAdGroupTimesMs:[J

    .line 878
    new-array v0, v0, [Z

    iput-object v0, p0, Landroidx/media3/ui/PlayerControlView;->extraPlayedAdGroups:[Z

    goto :goto_0

    .line 880
    :cond_0
    invoke-static {p2}, Landroidx/media3/common/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object p2, v1

    check-cast p2, [Z

    .line 881
    array-length v1, p1

    array-length v2, p2

    if-ne v1, v2, :cond_1

    const/4 v0, 0x1

    :cond_1
    invoke-static {v0}, Landroidx/media3/common/util/Assertions;->checkArgument(Z)V

    .line 882
    iput-object p1, p0, Landroidx/media3/ui/PlayerControlView;->extraAdGroupTimesMs:[J

    .line 883
    iput-object p2, p0, Landroidx/media3/ui/PlayerControlView;->extraPlayedAdGroups:[Z

    .line 885
    :goto_0
    invoke-direct {p0}, Landroidx/media3/ui/PlayerControlView;->updateTimeline()V

    .line 886
    return-void
.end method

.method public setOnFullScreenModeChangedListener(Landroidx/media3/ui/PlayerControlView$OnFullScreenModeChangedListener;)V
    .locals 4
    .param p1, "listener"    # Landroidx/media3/ui/PlayerControlView$OnFullScreenModeChangedListener;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1116
    iput-object p1, p0, Landroidx/media3/ui/PlayerControlView;->onFullScreenModeChangedListener:Landroidx/media3/ui/PlayerControlView$OnFullScreenModeChangedListener;

    .line 1117
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->fullscreenButton:Landroid/widget/ImageView;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz p1, :cond_0

    move v3, v1

    goto :goto_0

    :cond_0
    move v3, v2

    :goto_0
    invoke-static {v0, v3}, Landroidx/media3/ui/PlayerControlView;->updateFullscreenButtonVisibility(Landroid/view/View;Z)V

    .line 1118
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->minimalFullscreenButton:Landroid/widget/ImageView;

    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    move v1, v2

    :goto_1
    invoke-static {v0, v1}, Landroidx/media3/ui/PlayerControlView;->updateFullscreenButtonVisibility(Landroid/view/View;Z)V

    .line 1119
    return-void
.end method

.method public setPlayer(Landroidx/media3/common/Player;)V
    .locals 4
    .param p1, "player"    # Landroidx/media3/common/Player;

    .line 824
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v0, v1, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v3

    :goto_0
    invoke-static {v0}, Landroidx/media3/common/util/Assertions;->checkState(Z)V

    .line 825
    if-eqz p1, :cond_2

    .line 826
    invoke-interface {p1}, Landroidx/media3/common/Player;->getApplicationLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_1

    goto :goto_1

    :cond_1
    move v2, v3

    goto :goto_2

    :cond_2
    :goto_1
    nop

    .line 825
    :goto_2
    invoke-static {v2}, Landroidx/media3/common/util/Assertions;->checkArgument(Z)V

    .line 827
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->player:Landroidx/media3/common/Player;

    if-ne v0, p1, :cond_3

    .line 828
    return-void

    .line 830
    :cond_3
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->player:Landroidx/media3/common/Player;

    if-eqz v0, :cond_4

    .line 831
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->player:Landroidx/media3/common/Player;

    iget-object v1, p0, Landroidx/media3/ui/PlayerControlView;->componentListener:Landroidx/media3/ui/PlayerControlView$ComponentListener;

    invoke-interface {v0, v1}, Landroidx/media3/common/Player;->removeListener(Landroidx/media3/common/Player$Listener;)V

    .line 833
    :cond_4
    iput-object p1, p0, Landroidx/media3/ui/PlayerControlView;->player:Landroidx/media3/common/Player;

    .line 834
    if-eqz p1, :cond_5

    .line 835
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->componentListener:Landroidx/media3/ui/PlayerControlView$ComponentListener;

    invoke-interface {p1, v0}, Landroidx/media3/common/Player;->addListener(Landroidx/media3/common/Player$Listener;)V

    .line 837
    :cond_5
    invoke-virtual {p0}, Landroidx/media3/ui/PlayerControlView;->updateAll()V

    .line 838
    return-void
.end method

.method public setProgressUpdateListener(Landroidx/media3/ui/PlayerControlView$ProgressUpdateListener;)V
    .locals 0
    .param p1, "listener"    # Landroidx/media3/ui/PlayerControlView$ProgressUpdateListener;

    .line 919
    iput-object p1, p0, Landroidx/media3/ui/PlayerControlView;->progressUpdateListener:Landroidx/media3/ui/PlayerControlView$ProgressUpdateListener;

    .line 920
    return-void
.end method

.method public setRepeatToggleModes(I)V
    .locals 5
    .param p1, "repeatToggleModes"    # I

    .line 1002
    iput p1, p0, Landroidx/media3/ui/PlayerControlView;->repeatToggleModes:I

    .line 1003
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->player:Landroidx/media3/common/Player;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->player:Landroidx/media3/common/Player;

    const/16 v3, 0xf

    invoke-interface {v0, v3}, Landroidx/media3/common/Player;->isCommandAvailable(I)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1004
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->player:Landroidx/media3/common/Player;

    invoke-interface {v0}, Landroidx/media3/common/Player;->getRepeatMode()I

    move-result v0

    .line 1005
    .local v0, "currentMode":I
    if-nez p1, :cond_0

    if-eqz v0, :cond_0

    .line 1007
    iget-object v3, p0, Landroidx/media3/ui/PlayerControlView;->player:Landroidx/media3/common/Player;

    invoke-interface {v3, v1}, Landroidx/media3/common/Player;->setRepeatMode(I)V

    goto :goto_0

    .line 1008
    :cond_0
    const/4 v3, 0x2

    if-ne p1, v2, :cond_1

    if-ne v0, v3, :cond_1

    .line 1010
    iget-object v3, p0, Landroidx/media3/ui/PlayerControlView;->player:Landroidx/media3/common/Player;

    invoke-interface {v3, v2}, Landroidx/media3/common/Player;->setRepeatMode(I)V

    goto :goto_0

    .line 1011
    :cond_1
    if-ne p1, v3, :cond_2

    if-ne v0, v2, :cond_2

    .line 1013
    iget-object v4, p0, Landroidx/media3/ui/PlayerControlView;->player:Landroidx/media3/common/Player;

    invoke-interface {v4, v3}, Landroidx/media3/common/Player;->setRepeatMode(I)V

    .line 1016
    .end local v0    # "currentMode":I
    :cond_2
    :goto_0
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->controlViewLayoutManager:Landroidx/media3/ui/PlayerControlViewLayoutManager;

    iget-object v3, p0, Landroidx/media3/ui/PlayerControlView;->repeatToggleButton:Landroid/widget/ImageView;

    if-eqz p1, :cond_3

    move v1, v2

    :cond_3
    invoke-virtual {v0, v3, v1}, Landroidx/media3/ui/PlayerControlViewLayoutManager;->setShowButton(Landroid/view/View;Z)V

    .line 1018
    invoke-direct {p0}, Landroidx/media3/ui/PlayerControlView;->updateRepeatModeButton()V

    .line 1019
    return-void
.end method

.method public setShowFastForwardButton(Z)V
    .locals 2
    .param p1, "showFastForwardButton"    # Z

    .line 938
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->controlViewLayoutManager:Landroidx/media3/ui/PlayerControlViewLayoutManager;

    iget-object v1, p0, Landroidx/media3/ui/PlayerControlView;->fastForwardButton:Landroid/view/View;

    invoke-virtual {v0, v1, p1}, Landroidx/media3/ui/PlayerControlViewLayoutManager;->setShowButton(Landroid/view/View;Z)V

    .line 939
    invoke-direct {p0}, Landroidx/media3/ui/PlayerControlView;->updateNavigation()V

    .line 940
    return-void
.end method

.method public setShowMultiWindowTimeBar(Z)V
    .locals 0
    .param p1, "showMultiWindowTimeBar"    # Z
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 846
    iput-boolean p1, p0, Landroidx/media3/ui/PlayerControlView;->showMultiWindowTimeBar:Z

    .line 847
    invoke-direct {p0}, Landroidx/media3/ui/PlayerControlView;->updateTimeline()V

    .line 848
    return-void
.end method

.method public setShowNextButton(Z)V
    .locals 2
    .param p1, "showNextButton"    # Z

    .line 958
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->controlViewLayoutManager:Landroidx/media3/ui/PlayerControlViewLayoutManager;

    iget-object v1, p0, Landroidx/media3/ui/PlayerControlView;->nextButton:Landroid/widget/ImageView;

    invoke-virtual {v0, v1, p1}, Landroidx/media3/ui/PlayerControlViewLayoutManager;->setShowButton(Landroid/view/View;Z)V

    .line 959
    invoke-direct {p0}, Landroidx/media3/ui/PlayerControlView;->updateNavigation()V

    .line 960
    return-void
.end method

.method public setShowPlayButtonIfPlaybackIsSuppressed(Z)V
    .locals 0
    .param p1, "showPlayButtonIfSuppressed"    # Z

    .line 860
    iput-boolean p1, p0, Landroidx/media3/ui/PlayerControlView;->showPlayButtonIfSuppressed:Z

    .line 861
    invoke-direct {p0}, Landroidx/media3/ui/PlayerControlView;->updatePlayPauseButton()V

    .line 862
    return-void
.end method

.method public setShowPreviousButton(Z)V
    .locals 2
    .param p1, "showPreviousButton"    # Z

    .line 948
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->controlViewLayoutManager:Landroidx/media3/ui/PlayerControlViewLayoutManager;

    iget-object v1, p0, Landroidx/media3/ui/PlayerControlView;->previousButton:Landroid/widget/ImageView;

    invoke-virtual {v0, v1, p1}, Landroidx/media3/ui/PlayerControlViewLayoutManager;->setShowButton(Landroid/view/View;Z)V

    .line 949
    invoke-direct {p0}, Landroidx/media3/ui/PlayerControlView;->updateNavigation()V

    .line 950
    return-void
.end method

.method public setShowRewindButton(Z)V
    .locals 2
    .param p1, "showRewindButton"    # Z

    .line 928
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->controlViewLayoutManager:Landroidx/media3/ui/PlayerControlViewLayoutManager;

    iget-object v1, p0, Landroidx/media3/ui/PlayerControlView;->rewindButton:Landroid/view/View;

    invoke-virtual {v0, v1, p1}, Landroidx/media3/ui/PlayerControlViewLayoutManager;->setShowButton(Landroid/view/View;Z)V

    .line 929
    invoke-direct {p0}, Landroidx/media3/ui/PlayerControlView;->updateNavigation()V

    .line 930
    return-void
.end method

.method public setShowShuffleButton(Z)V
    .locals 2
    .param p1, "showShuffleButton"    # Z

    .line 1032
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->controlViewLayoutManager:Landroidx/media3/ui/PlayerControlViewLayoutManager;

    iget-object v1, p0, Landroidx/media3/ui/PlayerControlView;->shuffleButton:Landroid/widget/ImageView;

    invoke-virtual {v0, v1, p1}, Landroidx/media3/ui/PlayerControlViewLayoutManager;->setShowButton(Landroid/view/View;Z)V

    .line 1033
    invoke-direct {p0}, Landroidx/media3/ui/PlayerControlView;->updateShuffleButton()V

    .line 1034
    return-void
.end method

.method public setShowSubtitleButton(Z)V
    .locals 2
    .param p1, "showSubtitleButton"    # Z

    .line 1047
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->controlViewLayoutManager:Landroidx/media3/ui/PlayerControlViewLayoutManager;

    iget-object v1, p0, Landroidx/media3/ui/PlayerControlView;->subtitleButton:Landroid/widget/ImageView;

    invoke-virtual {v0, v1, p1}, Landroidx/media3/ui/PlayerControlViewLayoutManager;->setShowButton(Landroid/view/View;Z)V

    .line 1048
    return-void
.end method

.method public setShowTimeoutMs(I)V
    .locals 1
    .param p1, "showTimeoutMs"    # I

    .line 981
    iput p1, p0, Landroidx/media3/ui/PlayerControlView;->showTimeoutMs:I

    .line 982
    invoke-virtual {p0}, Landroidx/media3/ui/PlayerControlView;->isFullyVisible()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 983
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->controlViewLayoutManager:Landroidx/media3/ui/PlayerControlViewLayoutManager;

    invoke-virtual {v0}, Landroidx/media3/ui/PlayerControlViewLayoutManager;->resetHideCallbacks()V

    .line 985
    :cond_0
    return-void
.end method

.method public setShowVrButton(Z)V
    .locals 2
    .param p1, "showVrButton"    # Z

    .line 1061
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->controlViewLayoutManager:Landroidx/media3/ui/PlayerControlViewLayoutManager;

    iget-object v1, p0, Landroidx/media3/ui/PlayerControlView;->vrButton:Landroid/widget/ImageView;

    invoke-virtual {v0, v1, p1}, Landroidx/media3/ui/PlayerControlViewLayoutManager;->setShowButton(Landroid/view/View;Z)V

    .line 1062
    return-void
.end method

.method public setTimeBarMinUpdateInterval(I)V
    .locals 2
    .param p1, "minUpdateIntervalMs"    # I

    .line 1102
    nop

    .line 1103
    const/16 v0, 0x10

    const/16 v1, 0x3e8

    invoke-static {p1, v0, v1}, Landroidx/media3/common/util/Util;->constrainValue(III)I

    move-result v0

    iput v0, p0, Landroidx/media3/ui/PlayerControlView;->timeBarMinUpdateIntervalMs:I

    .line 1104
    return-void
.end method

.method public setVrButtonListener(Landroid/view/View$OnClickListener;)V
    .locals 2
    .param p1, "onClickListener"    # Landroid/view/View$OnClickListener;

    .line 1070
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->vrButton:Landroid/widget/ImageView;

    if-eqz v0, :cond_1

    .line 1071
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->vrButton:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1072
    if-eqz p1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Landroidx/media3/ui/PlayerControlView;->vrButton:Landroid/widget/ImageView;

    invoke-direct {p0, v0, v1}, Landroidx/media3/ui/PlayerControlView;->updateButton(ZLandroid/view/View;)V

    .line 1074
    :cond_1
    return-void
.end method

.method public show()V
    .locals 1

    .line 1126
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->controlViewLayoutManager:Landroidx/media3/ui/PlayerControlViewLayoutManager;

    invoke-virtual {v0}, Landroidx/media3/ui/PlayerControlViewLayoutManager;->show()V

    .line 1127
    return-void
.end method

.method updateAll()V
    .locals 0

    .line 1157
    invoke-direct {p0}, Landroidx/media3/ui/PlayerControlView;->updatePlayPauseButton()V

    .line 1158
    invoke-direct {p0}, Landroidx/media3/ui/PlayerControlView;->updateNavigation()V

    .line 1159
    invoke-direct {p0}, Landroidx/media3/ui/PlayerControlView;->updateRepeatModeButton()V

    .line 1160
    invoke-direct {p0}, Landroidx/media3/ui/PlayerControlView;->updateShuffleButton()V

    .line 1161
    invoke-direct {p0}, Landroidx/media3/ui/PlayerControlView;->updateTrackLists()V

    .line 1162
    invoke-direct {p0}, Landroidx/media3/ui/PlayerControlView;->updatePlaybackSpeedList()V

    .line 1163
    invoke-direct {p0}, Landroidx/media3/ui/PlayerControlView;->updateTimeline()V

    .line 1164
    return-void
.end method

.method public updateIsFullscreen(Z)V
    .locals 1
    .param p1, "isFullscreen"    # Z

    .line 1592
    iget-boolean v0, p0, Landroidx/media3/ui/PlayerControlView;->isFullscreen:Z

    if-ne v0, p1, :cond_0

    .line 1593
    return-void

    .line 1596
    :cond_0
    iput-boolean p1, p0, Landroidx/media3/ui/PlayerControlView;->isFullscreen:Z

    .line 1597
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->fullscreenButton:Landroid/widget/ImageView;

    invoke-direct {p0, v0, p1}, Landroidx/media3/ui/PlayerControlView;->updateFullscreenButtonForState(Landroid/widget/ImageView;Z)V

    .line 1598
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->minimalFullscreenButton:Landroid/widget/ImageView;

    invoke-direct {p0, v0, p1}, Landroidx/media3/ui/PlayerControlView;->updateFullscreenButtonForState(Landroid/widget/ImageView;Z)V

    .line 1600
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->onFullScreenModeChangedListener:Landroidx/media3/ui/PlayerControlView$OnFullScreenModeChangedListener;

    if-eqz v0, :cond_1

    .line 1601
    iget-object v0, p0, Landroidx/media3/ui/PlayerControlView;->onFullScreenModeChangedListener:Landroidx/media3/ui/PlayerControlView$OnFullScreenModeChangedListener;

    invoke-interface {v0, p1}, Landroidx/media3/ui/PlayerControlView$OnFullScreenModeChangedListener;->onFullScreenModeChanged(Z)V

    .line 1603
    :cond_1
    return-void
.end method
