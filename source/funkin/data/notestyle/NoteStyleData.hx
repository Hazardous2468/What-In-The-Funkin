package funkin.data.notestyle;

import haxe.DynamicAccess;
import funkin.data.animation.AnimationData;

/**
 * A type definition for the data in a note style JSON file.
 * @see https://lib.haxe.org/p/json2object/
 */
typedef NoteStyleData =
{
  /**
   * The version number of the note style data schema.
   * When making changes to the note style data format, this should be incremented,
   * and a migration function should be added to NoteStyleDataParser to handle old versions.
   */
  @:default(funkin.data.notestyle.NoteStyleRegistry.NOTE_STYLE_DATA_VERSION)
  var version:String;

  /**
   * The readable title of the note style.
   */
  var name:String;

  /**
   * The author of the note style.
   */
  var author:String;

  /**
   * The note style to use as a fallback/parent.
   * @default null
   */
  @:optional
  var fallback:Null<String>;

  /**
   * Whether or not this notestyle is visible in drop down menu's.
   * @default true
   */
  @:default(true) @:optional
  var visible:Null<Bool>;

  /**
   * Data for each of the assets in the note style.
   */
  var assets:NoteStyleAssetsData;
}

typedef NoteStyleAssetsData =
{
  /**
   * The sprites for the notes.
   * @default The sprites from the fallback note style.
   */
  @:optional
  var note:NoteStyleAssetData<NoteStyleData_Note>;

  /**
   * The sprites for the hold notes.
   * @default The sprites from the fallback note style.
   */
  @:optional
  var holdNote:NoteStyleAssetData<NoteStyleData_HoldNote>;

  /**
   * The sprites for the strumline.
   * @default The sprites from the fallback note style.
   */
  @:optional
  var noteStrumline:NoteStyleAssetData<NoteStyleData_NoteStrumline>;

  /**
   * The sprites for the note splashes.
   */
  @:optional
  var noteSplash:NoteStyleAssetData<NoteStyleData_NoteSplash>;

  /**
   * The sprites for the hold note covers.
   */
  @:optional
  var holdNoteCover:NoteStyleAssetData<NoteStyleData_HoldNoteCover>;

  /**
   * The THREE sound (and an optional pre-READY graphic).
   */
  @:optional
  var countdownThree:NoteStyleAssetData<NoteStyleData_Countdown>;

  /**
   * The TWO sound and READY graphic.
   */
  @:optional
  var countdownTwo:NoteStyleAssetData<NoteStyleData_Countdown>;

  /**
   * The ONE sound and SET graphic.
   */
  @:optional
  var countdownOne:NoteStyleAssetData<NoteStyleData_Countdown>;

  /**
   * The GO sound and GO! graphic.
   */
  @:optional
  var countdownGo:NoteStyleAssetData<NoteStyleData_Countdown>;

  /**
   * The SICK! judgement.
   */
  @:optional
  var judgementSick:NoteStyleAssetData<NoteStyleData_Judgement>;

  /**
   * The GOOD! judgement.
   */
  @:optional
  var judgementGood:NoteStyleAssetData<NoteStyleData_Judgement>;

  /**
   * The BAD! judgement.
   */
  @:optional
  var judgementBad:NoteStyleAssetData<NoteStyleData_Judgement>;

  /**
   * The SHIT! judgement.
   */
  @:optional
  var judgementShit:NoteStyleAssetData<NoteStyleData_Judgement>;

  @:optional
  var comboNumber0:NoteStyleAssetData<NoteStyleData_ComboNum>;
  @:optional
  var comboNumber1:NoteStyleAssetData<NoteStyleData_ComboNum>;
  @:optional
  var comboNumber2:NoteStyleAssetData<NoteStyleData_ComboNum>;
  @:optional
  var comboNumber3:NoteStyleAssetData<NoteStyleData_ComboNum>;
  @:optional
  var comboNumber4:NoteStyleAssetData<NoteStyleData_ComboNum>;
  @:optional
  var comboNumber5:NoteStyleAssetData<NoteStyleData_ComboNum>;
  @:optional
  var comboNumber6:NoteStyleAssetData<NoteStyleData_ComboNum>;
  @:optional
  var comboNumber7:NoteStyleAssetData<NoteStyleData_ComboNum>;
  @:optional
  var comboNumber8:NoteStyleAssetData<NoteStyleData_ComboNum>;
  @:optional
  var comboNumber9:NoteStyleAssetData<NoteStyleData_ComboNum>;
}

/**
 * Data shared by all note style assets.
 */
typedef NoteStyleAssetData<T> =
{
  /**
   * The image to use for the asset. May be a Sparrow sprite sheet.
   */
  var assetPath:String;

  /**
   * The scale to render the note at.
   * @default 1.0
   */
  @:default(1.0) @:optional
  var scale:Float;

  /**
   * Offset the sprite's position by this amount.
   * @default [0, 0]
   */
  @:default([0, 0]) @:optional
  var offsets:Null<Array<Float>>;

  /**
   * Used by the rotate modifier to correct the note's sprite back properly.
   * Should really not be needed but I can't fix the damn offset the rotate mod causes :(
   * @default 0.0
   */
  @:default(0.0) @:optional
  var rotateModOffsetX:Null<Float>;

  /**
   * If true, the note is a pixel sprite, and will be rendered without anti-aliasing.
   */
  @:default(false) @:optional
  var isPixel:Bool;

  @:default(1.0) @:optional
  var alpha:Float;

  /**
   * If true, animations will be played on the graphic.
   * @default `false` to save performance.
   */
  @:default(false) @:optional
  var animated:Bool;

  /**
   * The structure of this data depends on the asset.
   */
  @:optional
  var data:Null<T>;
}

typedef NoteStyleData_Note =
{
  var left:UnnamedAnimationData;
  var down:UnnamedAnimationData;
  var up:UnnamedAnimationData;
  var right:UnnamedAnimationData;
}

typedef NoteStyleData_Countdown =
{
  var audioPath:String;
}

typedef NoteStyleData_HoldNote =
{
  /**
   * If true, holds are rendered behind the strums / receptors!
   * @default Holds are rendered in front by default!
   */
  @:optional @:default(false)
  var behindStrums:Bool;
};

typedef NoteStyleData_Judgement =
{
}

typedef NoteStyleData_ComboNum =
{
}

/**
 * Data on animations for each direction of the strumline.
 */
typedef NoteStyleData_NoteStrumline =
{
  /**
   * Offset the entire strumLine by this amount. WITF Exclusive!
   * @default [0, 0]
   */
  @:default([0, 0]) @:optional
  var initialOffsets:Null<Array<Float>>;

  /**
   * Used by the rotate modifier to correct the note's sprite back properly.
   * Should really not be needed but I can't fix the damn offset the rotate mod causes :(
   * @default 0.0
   */
  @:default(0.0) @:optional
  var rotateModOffsetX:Null<Float>;

  var leftStatic:UnnamedAnimationData;
  var leftPress:UnnamedAnimationData;
  var leftConfirm:UnnamedAnimationData;
  var leftConfirmHold:UnnamedAnimationData;
  var downStatic:UnnamedAnimationData;
  var downPress:UnnamedAnimationData;
  var downConfirm:UnnamedAnimationData;
  var downConfirmHold:UnnamedAnimationData;
  var upStatic:UnnamedAnimationData;
  var upPress:UnnamedAnimationData;
  var upConfirm:UnnamedAnimationData;
  var upConfirmHold:UnnamedAnimationData;
  var rightStatic:UnnamedAnimationData;
  var rightPress:UnnamedAnimationData;
  var rightConfirm:UnnamedAnimationData;
  var rightConfirmHold:UnnamedAnimationData;
}

typedef NoteStyleData_NoteSplash =
{
  /**
   * If false, note splashes are entirely hidden on this note style.
   * @default Note splashes are enabled.
   */
  @:optional @:default(true)
  var enabled:Bool;

  /**
   * Use to adjust the width and height in the zPerspective Calcs. Note that this is a multiplier!
   * @default [1.0, 1.0]
   */
  @:default([1.0, 1.0]) @:optional
  var zCalcMult:Null<Array<Float>>;

  /**
   * If true, note splashes will copy the HSV shader values from the note that triggered them (if possible).
   * @default Default vanilla behaviour (in other words, doesn't copy the HSV values)
   */
  @:optional @:default(false)
  var copyHSV:Bool;

  @:optional @:default(24)
  var framerateDefault:Int;
  @:optional @:default(2)
  var framerateVariance:Int;
  @:optional @:default("normal")
  var blendMode:String;
  @:optional
  var leftSplashes:Array<UnnamedAnimationData>;
  @:optional
  var downSplashes:Array<UnnamedAnimationData>;
  @:optional
  var upSplashes:Array<UnnamedAnimationData>;
  @:optional
  var rightSplashes:Array<UnnamedAnimationData>;
};

typedef NoteStyleData_HoldNoteCover =
{
  /**
   * If false, hold note covers are entirely hidden on this note style.
   * @default Hold note covers are enabled.
   */
  @:optional @:default(true)
  var enabled:Bool;

  /**
   * If true, note splashes will copy the HSV shader values from the note that triggered them (if possible).
   * @default Default vanilla behaviour (in other words, doesn't copy the HSV values)
   */
  @:optional @:default(false)
  var copyHSV:Bool;

  /**
   * If true, the cover is rendered behind the strums / receptors!
   * @default Covers are rendered in front by default!
   */
  @:optional @:default(false)
  var behindStrums:Bool;

  /**
   * If true, the cover is positioned ontop of the strumline notes like default.
   * If false, the cover is positioned at the very end of the hold note instead (where it is being clipped).
   * @default Default vanilla behaviour
   */
  @:optional @:default(false)
  var holdPositioned:Bool;

  /**
   * Scale Multiplier on the x axis to stretch a hold cover for wider hold note sprites
   * @default 1.0
   */
  @:default(1.0) @:optional
  var scaleX:Null<Float>;

  /**
   * Use to mark the origin point of the sprite (in pixels)
   * @default The 3rd slot refers to whether autoOrigin should be enabled or not. (origin[2] >= 1 means enabled)
   */
  @:optional @:default([0.0, 0.0, 1])
  var origin:Null<Array<Float>>;

  /**
   * Use to adjust the width and height in the zPerspective Calcs. Note that this is a multiplier based on the width / height!
   * Default values based on making funkin notestyle work.
   * @default [1.08, 0.75]
   */
  @:default([1.08, 0.75]) @:optional
  var zCalcMult:Null<Array<Float>>;

  @:optional
  var left:NoteStyleData_HoldNoteCoverDirectionData;
  @:optional
  var down:NoteStyleData_HoldNoteCoverDirectionData;
  @:optional
  var up:NoteStyleData_HoldNoteCoverDirectionData;
  @:optional
  var right:NoteStyleData_HoldNoteCoverDirectionData;
};

typedef NoteStyleData_HoldNoteCoverDirectionData =
{
  /**
   * Optionally specify an asset path to use for this specific animation.
   * @:default The assetPath of the main holdNoteCover asset
   */
  @:optional
  var assetPath:String;

  @:optional
  var start:UnnamedAnimationData;
  @:optional
  var hold:UnnamedAnimationData;
  @:optional
  var end:UnnamedAnimationData;
}
