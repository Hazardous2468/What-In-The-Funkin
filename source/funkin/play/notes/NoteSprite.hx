package funkin.play.notes;

import flixel.FlxBasic;
import flixel.graphics.FlxGraphic;
import flixel.graphics.frames.FlxAtlasFrames;
import flixel.graphics.frames.FlxFrame;
import funkin.data.song.SongData.NoteParamData;
import funkin.data.song.SongData.SongNoteData;
import funkin.graphics.FunkinSprite;
import funkin.graphics.ZSpriteProjected;
import funkin.graphics.ZSprite;
import funkin.graphics.shaders.HSVNotesShader;
import funkin.play.modchartSystem.NoteData;
import funkin.play.notes.notestyle.NoteStyle;

class NoteSprite extends ZSpriteProjected
{
  public var noteModData:NoteData;

  static final DIRECTION_COLORS:Array<String> = ['purple', 'blue', 'green', 'red'];

  /**
   * The hold note sprite for this note.
   */
  public var holdNoteSprite:SustainTrail;

  // The Hue, Saturation, Value Shader attached to this note sprites. Mainly used for quant coloured note styles
  public var hsvShader:HSVNotesShader;
  // Multiplies the hitWindow size by this amount. Unused if FEATURE_WITF_INPUTS is enabled.
  public var hitWindowMultiplier:Float = 1;

  /**
   * The strum time at which the note should be hit, in milliseconds.
   */
  public var strumTime(get, set):Float;

  function get_strumTime():Float
  {
    return this.noteData?.time ?? 0.0;
  }

  function set_strumTime(value:Float):Float
  {
    if (this.noteData == null) return value;
    return this.noteData.time = value;
  }

  /**
   * The length for which the note should be held, in milliseconds.
   * Defaults to 0 for single notes.
   */
  public var length(get, set):Float;

  function get_length():Float
  {
    return this.noteData?.length ?? 0.0;
  }

  function set_length(value:Float):Float
  {
    if (this.noteData == null) return value;
    return this.noteData.length = value;
  }

  /**
   * An extra attribute for the note.
   * For example, whether the note is an "alt" note, or whether it has custom behavior on hit.
   */
  public var kind(get, set):Null<String>;

  function get_kind():Null<String>
  {
    return this.noteData?.kind;
  }

  function set_kind(value:String):String
  {
    if (this.noteData == null) return value;
    return this.noteData.kind = value;
  }

  /**
   * An array of custom parameters for this note
   */
  public var params(get, set):Array<NoteParamData>;

  function get_params():Array<NoteParamData>
  {
    return this.noteData?.params ?? [];
  }

  function set_params(value:Array<NoteParamData>):Array<NoteParamData>
  {
    if (this.noteData == null) return value;
    return this.noteData.params = value;
  }

  /**
   * The data of the note (i.e. the direction.)
   */
  public var direction(default, set):NoteDirection;

  function set_direction(value:Int):Int
  {
    if (frames == null) return value;

    playNoteAnimation(value);

    this.direction = value;
    return this.direction;
  }

  /**
   * The note data associated with this note sprite.
   * This is used to store the strum time, length, and other properties.
   */
  public var noteData:SongNoteData;

  /**
   * Set this to `false` to disable scoring for this note.
   * The note will no longer count towards ratings, points, or accuracy.
   * @default `true` to enable scoring.
   */
  public var scoreable:Bool = true;

  /**
   * Whether this note is a hold note.
   * This is true if the length is greater than 0.
   */
  public var isHoldNote(get, never):Bool;

  function get_isHoldNote():Bool
  {
    return noteData.length > 0;
  }

  /**
   * The Y Offset of the note.
   */
  public var yOffset:Float = 0.0;

  /**
   * Set this flag to true when hitting the note to avoid scoring it multiple times.
   */
  public var hasBeenHit:Bool = false;

  /**
   * Register this note as hit only after any other notes
   */
  public var lowPriority:Bool = false;

  /**
   * This is true if the note is later than the strumline's hitzone (`HIT_WINDOW_MS`),
   * and thus can't be hit by the player.
   * It will be destroyed after it moves offscreen.
   * Managed by PlayState.
   */
  public var hasMissed:Bool;

  /**
   * This is true if the note is earlier than the strumline's hitzone (`HIT_WINDOW_MS`),
   * and thus can't be hit by the player.
   * Managed by PlayState.
   */
  public var tooEarly:Bool;

  /**
   * This is true if the note is within the strumline's hitzone (`HIT_WINDOW_MS`),
   * and thus may be hit by the player.
   * Managed by PlayState.
   */
  public var mayHit:Bool;

  /**
   * This is true if the PlayState has performed the logic for missing this note.
   * Subtracting score, subtracting health, etc.
   */
  public var handledMiss:Bool;

  public var vwooshing:Bool = false;

  @:access(flixel.FlxCamera)
  override public function draw():Void
  {
    if (this.alpha <= 0 || !this.visible || !this.alive)
    {
      return;
    }
    var strumExtraModData = noteModData?.whichStrumNote?.strumExtraModData ?? null;
    projectionEnabled = strumExtraModData?.threeD ?? false;
    playfieldSkewCenterX = (strumExtraModData?.playfieldX ?? FlxG.width / 2);
    playfieldSkewCenterY = (strumExtraModData?.playfieldY ?? FlxG.height / 2);
    playfieldSkewCenterZ = (strumExtraModData?.playfieldZ ?? 0);
    super.draw();
  }

  // for identifying what noteStyle this notesprite is using in hxScript or even lua
  public var noteStyleName:String = "funkin";

  public function new(noteStyle:NoteStyle, direction:Int = 0)
  {
    super(0, -9999);
    this.direction = direction;

    this.hsvShader = new HSVNotesShader();

    noteModData = new NoteData();

    this.alpha = 1;

    setupNoteGraphic(noteStyle);
    vwooshing = false;

    this.applyAngularVelocityOffset = true;
  }

  public var targetScale:Float = 0.7;
  public var noteStyleOffsets:Array<Float> = [0, 0];
  public var rotateModOffsetX:Float = 0;

  /**
   * Creates frames and animations
   * @param noteStyle The `NoteStyle` instance
   */
  public function setupNoteGraphic(noteStyle:NoteStyle):Void
  {
    noteStyle.buildNoteSprite(this);

    noteStyleOffsets = noteStyle.getNoteOffsets();
    rotateModOffsetX = noteStyle.getRotateModOffset_Note();
    noteStyleName = noteStyle.id;

    this.shader = hsvShader;
    resetStealthGlow(false);

    targetScale = this.scale.x;

    // `false` disables the update() function for performance.
    this.active = noteStyle.isNoteAnimated();
  }

  /**
   * Retrieve the value of the param with the given name
   * @param name Name of the param
   * @return Null<Dynamic>
   */
  public function getParam(name:String):Null<Dynamic>
  {
    for (param in params)
    {
      if (param.name == name)
      {
        return param.value;
      }
    }
    return null;
  }

  #if FLX_DEBUG
  /**
   * Call this to override how debug bounding boxes are drawn for this sprite.
   */
  override public function drawDebugOnCamera(camera:flixel.FlxCamera):Void
  {
    if (!camera.visible || !camera.exists || !isOnScreen(camera)) return;

    var gfx = beginDrawDebug(camera);

    var rect = getBoundingBox(camera);
    trace('note sprite bounding box: ' + rect.x + ', ' + rect.y + ', ' + rect.width + ', ' + rect.height);

    gfx.lineStyle(2, 0xFFFF66FF, 0.5); // thickness, color, alpha
    gfx.drawRect(rect.x, rect.y, rect.width, rect.height);

    gfx.lineStyle(2, 0xFFFFFF66, 0.5); // thickness, color, alpha
    gfx.drawRect(rect.x, rect.y + rect.height / 2, rect.width, 1);

    endDrawDebug(camera);
  }
  #end

  function playNoteAnimation(value:Int):Void
  {
    animation.play(DIRECTION_COLORS[value] + 'Scroll');
  }

  public function desaturate():Void
  {
    this.hsvShader.saturation = 0.2;
    this.shader = this.hsvShader;
  }

  public function setHue(hue:Float):Void
  {
    this.hsvShader.hue = hue;
    if (hue != 1.0) this.shader = this.hsvShader;
  }

  override public function revive():Void
  {
    super.revive();
    this.visible = true;
    this.alpha = 1.0;
    this.active = false;
    this.tooEarly = false;
    this.hasBeenHit = false;
    this.mayHit = false;
    this.hasMissed = false;
    this.handledMiss = false;
    this.holdNoteSprite = null;

    this.lowPriority = false;
    this.hitWindowMultiplier = 1.0;

    // The hsvShader should only be applied when it's necessary.
    // Otherwise, it should be turned off to keep note batching.
    this.shader = null;
    this.hsvShader.hue = 1.0;
    this.hsvShader.saturation = 1.0;
    this.hsvShader.value = 1.0;

    resetStealthGlow();
  }

  // call this to reset stealthGlow back to default values

  public function resetStealthGlow(skipUpdate:Bool = false):Void
  {
    this.stealthGlow = 0.0;
    this.stealthGlowBlue = 1.0;
    this.stealthGlowGreen = 1.0;
    this.stealthGlowRed = 1.0;
    this.redMult = 1.0;
    this.greenMult = 1.0;
    this.blueMult = 1.0;
    if (!skipUpdate) updateStealthGlow();
  }

  // call this to update the stealthglow on the hsv shader

  public function updateStealthGlow():Void
  {
    this.hsvShader.stealthGlow = stealthGlow;
    this.hsvShader.stealthGlowBlue = stealthGlowBlue;
    this.hsvShader.stealthGlowGreen = stealthGlowGreen;
    this.hsvShader.stealthGlowRed = stealthGlowRed;
    this.hsvShader.redMult = redMult;
    this.hsvShader.blueMult = blueMult;
    this.hsvShader.greenMult = greenMult;
  }

  override public function kill():Void
  {
    super.kill();
    vwooshing = false;
  }

  override public function destroy():Void
  {
    // This function should ONLY get called as you leave PlayState entirely.
    // Otherwise, we want the game to keep reusing note sprites to save memory.
    super.destroy();
  }
}
