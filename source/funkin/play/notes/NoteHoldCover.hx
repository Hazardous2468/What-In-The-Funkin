package funkin.play.notes;

import flixel.FlxSprite;
import flixel.graphics.frames.FlxFramesCollection;
import flixel.group.FlxSpriteGroup.FlxTypedSpriteGroup;
import funkin.graphics.ZSpriteProjected;
import funkin.play.modchartSystem.ModConstants;
import funkin.play.notes.notestyle.NoteStyle;
import funkin.util.assets.FlxAnimationUtil;
import funkin.graphics.shaders.HSVNotesShader;
import funkin.play.modchartSystem.NoteData;

// This class is so weird -Hazard24
class NoteHoldCover extends FlxTypedSpriteGroup<ZSpriteProjected>
{
  static final FRAMERATE_DEFAULT:Int = 24;

  public var holdNote:SustainTrail;
  public var glow:ZSpriteProjected;
  public var holdNoteDir:Int = 0;

  var hsvShader:HSVNotesShader;

  public var noteStyle:NoteStyle;
  // true if using spiral hold, false if not. Done this way so when the hold is finished, it keeps its angle.
  public var isSpiralHold:Bool = false;
  // Custom position logic added by WITF that positions holdCovers at the ends of holds (where they get clipped) instead of at the strumNote.
  public var holdPositioned(default, set):Bool;
  public var noteModData:NoteData;

  function set_holdPositioned(value:Bool):Bool
  {
    if (glow != null) glow.autoCalculatePerspective = !value;
    holdPositioned = value;
    return holdPositioned;
  }

  public function new(noteStyle:NoteStyle)
  {
    super(0, 0);
    setupHoldNoteCover(noteStyle);
    this.hsvShader = new HSVNotesShader();
    this.shader = hsvShader;
  }

  public function setHSV(hue:Float, sat:Float, val:Float):Void
  {
    if (hsvShader != null)
    {
      this.hsvShader.hue = hue;
      this.hsvShader.saturation = sat;
      this.hsvShader.value = val;
    }
  }

  public var targetScale:Float = 1.0;

  /**
   * Add ALL the animations to this sprite. We will recycle and reuse the FlxSprite multiple times.
   */
  function setupHoldNoteCover(noteStyle:NoteStyle):Void
  {
    this.noteStyle = noteStyle;

    glow = new ZSpriteProjected();
    glow.isHoldCover = true;
    glow.coverBehindStrums = noteStyle.holdCoversBehindStrums();
    add(glow);
    glow.applyAngularVelocityOffset = true;

    // TODO: null check here like how NoteSplash does
    noteStyle.buildHoldCoverSprite(this);
    targetScale = this.scale.x;
    glow.animation.onFinish.add(this.onAnimationFinished);

    if (glow.animation.getAnimationList().length < 3 * 4)
    {
      trace('WARNING: NoteHoldCover failed to initialize all animations.');
    }

    final holdOrigin = noteStyle.getHoldCoverOrigin();
    if (holdOrigin == null)
    {
      autoOrigin = true;
    }
    else
    {
      if (holdOrigin.length >= 2 && holdOrigin[2] >= 1)
      {
        autoOrigin = true;
      }
      else
      {
        autoOrigin = false;
        this.glow.origin.set(holdOrigin[0], holdOrigin[1]); // Magic numbers which make it rotate from the center properly!
      }
    }
  }

  public var autoOrigin:Bool = false;

  public override function update(elapsed):Void
  {
    if (autoOrigin) glow.centerOrigin();
    if (!holdPositioned)
    {
      var o = noteStyle.getHoldCoverZCalcOffsetMultipliers();
      glow.perspectiveWidth = glow.width * o[0];
      glow.perspectiveHeight = glow.height * o[1];
    }
    super.update(elapsed);
  }

  public function playStart():Void
  {
    final direction:NoteDirection = holdNote.noteDirection;
    holdNoteDir = direction;
    glow.setPosition(this.x, this.y);
    glow.animation.play('holdCoverStart${direction.colorName.toTitleCase()}');
    glow.shader = hsvShader;
  }

  public function playContinue():Void
  {
    final direction:NoteDirection = holdNote?.noteDirection ?? holdNoteDir;
    glow.animation.play('holdCover${direction.colorName.toTitleCase()}');
    glow.shader = hsvShader;
  }

  public function playEnd():Void
  {
    final direction:NoteDirection = holdNote?.noteDirection ?? holdNoteDir;
    glow.animation.play('holdCoverEnd${direction.colorName.toTitleCase()}');
    glow.shader = hsvShader;
  }

  override public function kill():Void
  {
    super.kill();

    this.visible = false;

    if (holdNote != null) holdNote.cover = null;

    if (glow != null) glow.visible = false;
  }

  override public function revive():Void
  {
    super.revive();

    this.visible = true;
    this.alpha = 1.0;

    if (glow != null) glow.visible = true;
  }

  public function onAnimationFinished(animationName:String):Void
  {
    if (animationName.startsWith('holdCoverStart'))
    {
      playContinue();
    }
    if (animationName.startsWith('holdCoverEnd'))
    {
      // *lightning* *zap* *crackle*
      this.visible = false;
      this.kill();
    }
  }
}
