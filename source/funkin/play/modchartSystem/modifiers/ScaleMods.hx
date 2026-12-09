package funkin.play.modchartSystem.modifiers;

import funkin.play.notes.Strumline;
import funkin.play.modchartSystem.NoteData;
import funkin.play.modchartSystem.modifiers.BaseModifier;
import flixel.math.FlxMath;
import funkin.play.modchartSystem.modifiers.RotateMods; // for scaleFrom modifier

// Contains all the mods related to scale / size!

class ScalePathsModifier extends Modifier
{
  public function new(name:String)
  {
    super(name, 0);
    displayName = "ScalePaths";
    this.skipIfBaseValue = true;
    unknown = false;
    pathMod = true;
  }

  override function noteMath(data:NoteData, strumLine:Strumline):Void
  {
    if (currentValue == 0 || data.noteType == "receptor" || data.inOrientPass) return;
    if (data.noteType == "path")
    {
      data.scaleX += currentValue;
      data.scaleY += currentValue;
      data.scaleZ += currentValue;
    }
  }
}

class ScaleModifier extends Modifier
{
  public function new(name:String)
  {
    super(name, 0);
    modPriority += 3; // apply before tiny
    displayName = "Scale";
    this.skipIfBaseValue = true;

    unknown = false;
    notesMod = true;
    holdsMod = true;
    strumsMod = true;
    pathMod = false;
  }

  override function noteMath(data:NoteData, strumLine:Strumline):Void
  {
    if (currentValue == 0 || data.noteType == "receptor" || data.inOrientPass) return;
    data.scaleX += currentValue;
    data.scaleY += currentValue;
    data.scaleZ += currentValue;
  }

  override function strumMath(data:NoteData, strumLine:Strumline):Void
  {
    if (currentValue == 0 || data.inOrientPass) return;
    data.scaleX += currentValue;
    data.scaleY += currentValue;
    data.scaleZ += currentValue;
  }
}

class ScaleXModifier extends Modifier
{
  public function new(name:String)
  {
    super(name, 0);
    modPriority += 3; // apply before tiny
    displayName = "ScaleX";
    this.skipIfBaseValue = true;

    unknown = false;
    notesMod = true;
    holdsMod = true;
    strumsMod = true;
    pathMod = false;
  }

  override function noteMath(data:NoteData, strumLine:Strumline):Void
  {
    if (currentValue == 0 || data.noteType == "receptor" || data.inOrientPass) return;
    data.scaleX += currentValue;
  }

  override function strumMath(data:NoteData, strumLine:Strumline):Void
  {
    if (currentValue == 0 || data.inOrientPass) return;
    data.scaleX += currentValue;
  }
}

class ScaleYModifier extends Modifier
{
  public function new(name:String)
  {
    super(name, 0);
    modPriority += 3; // apply before tiny
    displayName = "ScaleY";
    this.skipIfBaseValue = true;

    unknown = false;
    notesMod = true;
    holdsMod = true;
    strumsMod = true;
    pathMod = false;
  }

  override function noteMath(data:NoteData, strumLine:Strumline):Void
  {
    if (currentValue == 0 || data.noteType == "receptor" || data.inOrientPass) return;
    data.scaleY += currentValue;
  }

  override function strumMath(data:NoteData, strumLine:Strumline):Void
  {
    if (currentValue == 0 || data.inOrientPass) return;
    data.scaleY += currentValue;
  }
}

class ScaleZModifier extends Modifier
{
  public function new(name:String)
  {
    super(name, 0);
    modPriority += 3; // apply before tiny
    displayName = "ScaleZ";
    this.skipIfBaseValue = true;

    unknown = false;
    notesMod = true;
    holdsMod = true;
    strumsMod = true;
    pathMod = false;
  }

  override function noteMath(data:NoteData, strumLine:Strumline):Void
  {
    if (currentValue == 0 || data.noteType == "receptor") return;
    data.scaleZ += currentValue;
  }

  override function strumMath(data:NoteData, strumLine:Strumline):Void
  {
    if (currentValue == 0) return;
    data.scaleZ += currentValue;
  }
}

class ScaleStrumsModifier extends Modifier
{
  public function new(name:String)
  {
    super(name, 0);
    modPriority += 3; // apply before tiny
    displayName = "ScaleStrums";
    this.skipIfBaseValue = true;
    unknown = false;
    strumsMod = true;
  }

  override function strumMath(data:NoteData, strumLine:Strumline):Void
  {
    if (currentValue == 0 || data.inOrientPass) return;
    data.scaleX += currentValue;
    data.scaleY += currentValue;
    data.scaleZ += currentValue;
  }
}

class ScaleXStrumsModifier extends Modifier
{
  public function new(name:String)
  {
    super(name, 0);
    modPriority += 3; // apply before tiny
    displayName = "ScaleStrumsX";
    this.skipIfBaseValue = true;
    unknown = false;
    strumsMod = true;
  }

  override function strumMath(data:NoteData, strumLine:Strumline):Void
  {
    if (currentValue == 0 || data.inOrientPass) return;
    data.scaleX += currentValue;
  }
}

class ScaleYStrumsModifier extends Modifier
{
  public function new(name:String)
  {
    super(name, 0);
    modPriority += 3; // apply before tiny
    displayName = "ScaleStrumsY";
    this.skipIfBaseValue = true;
    unknown = false;
    strumsMod = true;
  }

  override function strumMath(data:NoteData, strumLine:Strumline):Void
  {
    if (currentValue == 0 || data.inOrientPass) return;
    data.scaleY += currentValue;
  }
}

class ScaleZStrumsModifier extends Modifier
{
  public function new(name:String)
  {
    super(name, 0);
    displayName = "ScaleStrumsZ";
    this.skipIfBaseValue = true;
    modPriority += 3; // apply before tiny
    unknown = false;
    strumsMod = true;
  }

  override function strumMath(data:NoteData, strumLine:Strumline):Void
  {
    if (currentValue == 0 || data.inOrientPass) return;
    data.scaleZ += currentValue;
  }
}

class ScaleNotesModifier extends Modifier
{
  public function new(name:String)
  {
    super(name, 0);
    modPriority += 3; // apply before tiny
    displayName = "ScaleNotes";
    this.skipIfBaseValue = true;
    unknown = false;
    notesMod = true;
  }

  override function noteMath(data:NoteData, strumLine:Strumline):Void
  {
    if (currentValue == 0 || data.noteType == "receptor" || data.inOrientPass) return;
    data.scaleX += currentValue;
    data.scaleY += currentValue;
    data.scaleZ += currentValue;
  }
}

class ScaleXNotesModifier extends Modifier
{
  public function new(name:String)
  {
    super(name, 0);
    modPriority += 3; // apply before tiny
    displayName = "ScaleNotesX";
    this.skipIfBaseValue = true;
    unknown = false;
    notesMod = true;
  }

  override function noteMath(data:NoteData, strumLine:Strumline):Void
  {
    if (currentValue == 0 || data.noteType == "receptor" || data.inOrientPass) return;
    data.scaleX += currentValue;
  }
}

class ScaleYNotesModifier extends Modifier
{
  public function new(name:String)
  {
    super(name, 0);
    modPriority += 3; // apply before tiny
    displayName = "ScaleNotesY";
    this.skipIfBaseValue = true;
    unknown = false;
    notesMod = true;
  }

  override function noteMath(data:NoteData, strumLine:Strumline):Void
  {
    if (currentValue == 0 || data.noteType == "receptor" || data.inOrientPass) return;
    data.scaleY += currentValue;
  }
}

class ScaleZNotesModifier extends Modifier
{
  public function new(name:String)
  {
    super(name, 0);
    modPriority += 3; // apply before tiny
    displayName = "ScaleNotesZ";
    this.skipIfBaseValue = true;
    unknown = false;
    notesMod = true;
  }

  override function noteMath(data:NoteData, strumLine:Strumline):Void
  {
    if (currentValue == 0 || data.noteType == "receptor" || data.inOrientPass) return;
    data.scaleZ += currentValue;
  }
}

class ScaleHoldsModifier extends Modifier
{
  public function new(name:String)
  {
    super(name, 0);
    modPriority += 3; // apply before tiny
    displayName = "ScaleHolds";
    this.skipIfBaseValue = true;
  }

  override function noteMath(data:NoteData, strumLine:Strumline):Void
  {
    if (data.noteType == "path" || currentValue == 0 || data.noteType == "receptor" || data.inOrientPass) return;
    if (data.noteType == "hold")
    {
      data.scaleX += currentValue;
      data.scaleY += currentValue;
      data.scaleZ += currentValue;
    }
  }
}

// Not perfect but close enough

class MiniModifier extends Modifier
{
  public function new(name:String)
  {
    super(name, 0);
    modPriority -= 5; // apply a bit later(after column stuff)
    displayName = "Mini";
    this.skipIfBaseValue = true;
    unknown = false;
    notesMod = true;
    holdsMod = true;
    strumsMod = true;
    pathMod = true;
  }

  override function noteMath(data:NoteData, strumLine:Strumline):Void
  {
    if (currentValue == 0 || data.noteType == "receptor") return;
    final tinyVal:Float = currentValue * 0.5;

    data.scaleX = FlxMath.lerp(data.scaleX, 0.0, tinyVal);
    data.scaleY = FlxMath.lerp(data.scaleY, 0.0, tinyVal);
  }

  override function speedMath(lane:Int, curPos:Float, strumLine:Strumline, isHoldNote = false):Float
  {
    return 1 - currentValue / 2;
  }

  override function strumMath(data:NoteData, strumLine:Strumline):Void
  {
    if (currentValue == 0) return;
    final tinyVal:Float = currentValue * 0.5;

    // final scalePointX:Float = (1.5 * Strumline.NOTE_SPACING) + strumLine.x;
    final scalePointX:Float = strumLine.x + (strumLine.width / 2);

    data.x = FlxMath.lerp(data.x, scalePointX, tinyVal);

    data.scaleX = FlxMath.lerp(data.scaleX, 0.0, tinyVal);
    data.scaleY = FlxMath.lerp(data.scaleY, 0.0, tinyVal);
  }
}

// Contains all the mods related to scale!

class TinyModifier extends Modifier
{
  public function new(name:String)
  {
    super(name, 0);
    modPriority += 1;
    displayName = "Tiny";
    this.skipIfBaseValue = true;
    unknown = false;
    notesMod = true;
    holdsMod = true;
    strumsMod = true;
    pathMod = false;
  }

  override function noteMath(data:NoteData, strumLine:Strumline):Void
  {
    if (data.noteType == "path" || currentValue == 0 || data.noteType == "receptor" || data.inOrientPass) return;
    data.scaleX = FlxMath.lerp(data.scaleX, 0.0, currentValue / 2);
    data.scaleY = FlxMath.lerp(data.scaleY, 0.0, currentValue / 2);
    data.scaleZ = FlxMath.lerp(data.scaleZ, 0.0, currentValue / 2);
  }

  override function strumMath(data:NoteData, strumLine:Strumline):Void
  {
    if (currentValue == 0 || data.inOrientPass) return;
    data.scaleX = FlxMath.lerp(data.scaleX, 0.0, currentValue / 2);
    data.scaleY = FlxMath.lerp(data.scaleY, 0.0, currentValue / 2);
    data.scaleZ = FlxMath.lerp(data.scaleZ, 0.0, currentValue / 2);
  }
}

class TinyXModifier extends Modifier
{
  public function new(name:String)
  {
    super(name, 0);
    displayName = "TinyX";
    this.skipIfBaseValue = true;
    unknown = false;
    notesMod = true;
    holdsMod = true;
    strumsMod = true;
    pathMod = false;
  }

  override function noteMath(data:NoteData, strumLine:Strumline):Void
  {
    if (data.noteType == "path" || currentValue == 0 || data.noteType == "receptor" || data.inOrientPass) return;
    data.scaleX = FlxMath.lerp(data.scaleX, 0.0, currentValue / 2);
  }

  override function strumMath(data:NoteData, strumLine:Strumline):Void
  {
    if (currentValue == 0 || data.inOrientPass) return;
    data.scaleX = FlxMath.lerp(data.scaleX, 0.0, currentValue / 2);
  }
}

class TinyYModifier extends Modifier
{
  public function new(name:String)
  {
    super(name, 0);
    displayName = "TinyY";
    this.skipIfBaseValue = true;
    unknown = false;
    notesMod = true;
    holdsMod = true;
    strumsMod = true;
    pathMod = false;
  }

  override function noteMath(data:NoteData, strumLine:Strumline):Void
  {
    if (data.noteType == "path" || currentValue == 0 || data.noteType == "receptor" || data.inOrientPass) return;
    data.scaleY = FlxMath.lerp(data.scaleY, 0.0, currentValue / 2);
  }

  override function strumMath(data:NoteData, strumLine:Strumline):Void
  {
    if (currentValue == 0 || data.inOrientPass) return;
    data.scaleY = FlxMath.lerp(data.scaleY, 0.0, currentValue / 2);
  }
}

class TinyZModifier extends Modifier
{
  public function new(name:String)
  {
    super(name, 0);
    displayName = "TinyZ";
    this.skipIfBaseValue = true;
    unknown = false;
    notesMod = true;
    holdsMod = true;
    strumsMod = true;
    pathMod = false;
  }

  override function noteMath(data:NoteData, strumLine:Strumline):Void
  {
    if (data.noteType == "path" || currentValue == 0 || data.noteType == "receptor" || data.inOrientPass) return;
    data.scaleZ = FlxMath.lerp(data.scaleZ, 0.0, currentValue / 2);
  }

  override function strumMath(data:NoteData, strumLine:Strumline):Void
  {
    if (currentValue == 0 || data.inOrientPass) return;
    data.scaleZ = FlxMath.lerp(data.scaleZ, 0.0, currentValue / 2);
  }
}

class TinyHoldsModifier extends Modifier
{
  public function new(name:String)
  {
    super(name, 0);
    displayName = "TinyHolds";
    this.skipIfBaseValue = true;
  }

  override function noteMath(data:NoteData, strumLine:Strumline):Void
  {
    if (data.noteType == "path" || currentValue == 0 || data.noteType == "receptor" || data.inOrientPass) return;
    if (data.noteType == "hold")
    {
      data.scaleX = FlxMath.lerp(data.scaleX, 0.0, currentValue / 2);
      data.scaleY = FlxMath.lerp(data.scaleY, 0.0, currentValue / 2);
      data.scaleZ = FlxMath.lerp(data.scaleZ, 0.0, currentValue / 2);
    }
  }
}

class TinyPathsModifier extends Modifier
{
  public function new(name:String)
  {
    super(name, 0);
    displayName = "TinyPaths";
    this.skipIfBaseValue = true;
    unknown = false;
    pathMod = true;
  }

  override function noteMath(data:NoteData, strumLine:Strumline):Void
  {
    if (currentValue == 0 || data.noteType == "receptor" || data.inOrientPass) return;
    if (data.noteType == "path")
    {
      data.scaleX = FlxMath.lerp(data.scaleX, 0.0, currentValue / 2);
      data.scaleY = FlxMath.lerp(data.scaleY, 0.0, currentValue / 2);
      data.scaleZ = FlxMath.lerp(data.scaleZ, 0.0, currentValue / 2);
    }
  }
}

class TinyStrumModifier extends Modifier
{
  public function new(name:String)
  {
    super(name, 0);
    displayName = "TinyStrums";
    this.skipIfBaseValue = true;
    unknown = false;
    strumsMod = true;
  }

  override function strumMath(data:NoteData, strumLine:Strumline):Void
  {
    if (currentValue == 0 || data.inOrientPass) return;
    data.scaleX = FlxMath.lerp(data.scaleX, 0.0, currentValue / 2);
    data.scaleY = FlxMath.lerp(data.scaleY, 0.0, currentValue / 2);
    data.scaleZ = FlxMath.lerp(data.scaleZ, 0.0, currentValue / 2);
  }
}

class TinyStrumXModifier extends Modifier
{
  public function new(name:String)
  {
    super(name, 0);
    displayName = "TinyStrumsX";
    this.skipIfBaseValue = true;
    unknown = false;
    strumsMod = true;
  }

  override function strumMath(data:NoteData, strumLine:Strumline):Void
  {
    if (currentValue == 0 || data.inOrientPass) return;
    data.scaleX = FlxMath.lerp(data.scaleX, 0.0, currentValue / 2);
  }
}

class TinyStrumYModifier extends Modifier
{
  public function new(name:String)
  {
    super(name, 0);
    displayName = "TinyStrumsY";
    this.skipIfBaseValue = true;
    unknown = false;
    strumsMod = true;
  }

  override function strumMath(data:NoteData, strumLine:Strumline):Void
  {
    if (currentValue == 0 || data.inOrientPass) return;
    data.scaleY = FlxMath.lerp(data.scaleY, 0.0, currentValue / 2);
  }
}

class TinyStrumZModifier extends Modifier
{
  public function new(name:String)
  {
    super(name, 0);
    displayName = "TinyStrumsZ";
    this.skipIfBaseValue = true;
    unknown = false;
    strumsMod = true;
  }

  override function strumMath(data:NoteData, strumLine:Strumline):Void
  {
    if (currentValue == 0 || data.inOrientPass) return;
    data.scaleZ = FlxMath.lerp(data.scaleZ, 0.0, currentValue / 2);
  }
}

class TinyNotesModifier extends Modifier
{
  public function new(name:String)
  {
    super(name, 0);
    displayName = "TinyNotes";
    this.skipIfBaseValue = true;
    unknown = false;
    notesMod = true;
  }

  override function noteMath(data:NoteData, strumLine:Strumline):Void
  {
    if (data.noteType == "path" || currentValue == 0 || data.noteType == "receptor" || data.inOrientPass) return;
    data.scaleX = FlxMath.lerp(data.scaleX, 0.0, currentValue / 2);
    data.scaleY = FlxMath.lerp(data.scaleY, 0.0, currentValue / 2);
    data.scaleZ = FlxMath.lerp(data.scaleZ, 0.0, currentValue / 2);
  }
}

class TinyNotesXModifier extends Modifier
{
  public function new(name:String)
  {
    super(name, 0);
    displayName = "TinyNotesX";
    this.skipIfBaseValue = true;
    unknown = false;
    notesMod = true;
  }

  override function noteMath(data:NoteData, strumLine:Strumline):Void
  {
    if (data.noteType == "path" || currentValue == 0 || data.noteType == "receptor" || data.inOrientPass) return;
    data.scaleX = FlxMath.lerp(data.scaleX, 0.0, currentValue / 2);
  }
}

class TinyNotesYModifier extends Modifier
{
  public function new(name:String)
  {
    super(name, 0);
    displayName = "TinyNotesY";
    this.skipIfBaseValue = true;
    unknown = false;
    notesMod = true;
  }

  override function noteMath(data:NoteData, strumLine:Strumline):Void
  {
    if (data.noteType == "path" || currentValue == 0 || data.noteType == "receptor" || data.inOrientPass) return;
    data.scaleY = FlxMath.lerp(data.scaleY, 0.0, currentValue / 2);
  }
}

class TinyNotesZModifier extends Modifier
{
  public function new(name:String)
  {
    super(name, 0);
    displayName = "TinyNotesZ";
    unknown = false;
    notesMod = true;
  }

  override function noteMath(data:NoteData, strumLine:Strumline):Void
  {
    if (data.noteType == "path" || currentValue == 0 || data.noteType == "receptor" || data.inOrientPass) return;
    data.scaleZ = FlxMath.lerp(data.scaleZ, 0.0, currentValue / 2);
  }
}

// Has the additional functionality of allowing you to move the scale point around (works the same as rotate mods!)

class ZoomModifier extends RotateModBase
{
  var doX:Bool = true;
  var doY:Bool = true;
  // If set to 0.5 or higher, will use scale2 instead. Otherwise use normal scale.
  var typeSubmod:ModifierSubValue;

  public function new(name:String)
  {
    super(name);
    displayName = "Zoom";
    modPriority = -9999;
    modPriority -= 10;
    this.setBaseValue(1, true);
    this.currentValue = 1;
    this.skipIfBaseValue = true;
    notPercentage = false;
    typeSubmod = createSubMod("type", 1.0, [
      "variant",
      "mode",
      "scale2",
      "multiplicative",
      "usescale2",
      "master",
      "final"
    ]);
  }

  var strumResultX:Array<Float> = [0, 0, 0, 0];
  var strumResultY:Array<Float> = [0, 0, 0, 0];

  // Returns the middle point of the strumLine.

  function getScalePivot_X(data:NoteData, strumLine:Strumline):Float
  {
    return strumLine.x + (strumLine.width / 2) + this.offsetX.value;
  }

  // Returns the point in the middle of the screen.

  function getScalePivot_Y(data:NoteData, strumLine:Strumline):Float
  {
    var r:Float = 0;
    if (data.noteType == "hold" || data.noteType == "path")
    {
      // r += strumRotateFunc_GetPivotY(data, data.whichStrumNote.weBelongTo);
      // return (FlxG.height / 2) - (data.whichStrumNote.height / 2) + this.offsetY.value;
      r += (FlxG.height / 2) - (data.whichStrumNote.height / 2);

      if (Preferences.downscroll)
      {
        r += (Strumline.STRUMLINE_SIZE / 2);
      }
      else
      {
        r += (Strumline.STRUMLINE_SIZE / 2) - Strumline.INITIAL_OFFSET;
      }
      r -= data.whichStrumNote.strumExtraModData.noteStyleOffsetY;
    }
    else
    {
      // r += strumRotateFunc_GetPivotY(data, data.whichStrumNote.weBelongTo);
      r += (FlxG.height / 2); // Can't be bothered to make this take into account strumline.y. Maybe a later update can add that.
    }
    r += this.offsetY.value;
    return r;
  }

  function doZoomX(data:NoteData, currentValue:Float, strumLine:Strumline):Void
  {
    final curVal:Float = (1 - currentValue);

    final memory:Float = data.x;

    var targetX:Float = getScalePivot_X(data, strumLine);

    var offsetX:Float = data.width * -0.5;
    if (data.noteType == "path" || data.noteType == "hold")
    {
      offsetX += data.noteStyleOffsets[0];
    }
    targetX += offsetX;

    if (data.noteType != "receptor")
    {
      data.x += strumResultX[data.direction];
    }

    data.x = FlxMath.lerp(data.x, targetX, curVal);
    if (data.noteType == "receptor")
    {
      strumResultX[data.direction] = memory - data.x;
    }
    if (typeSubmod.value >= 0.5) data.scaleX2 *= currentValue;
    else
      data.scaleX *= currentValue;
  }

  function doZoomY(data:NoteData, currentValue:Float, strumLine:Strumline):Void
  {
    final curVal:Float = (1 - currentValue);

    final memory:Float = data.y;

    var targetY:Float = getScalePivot_Y(data, strumLine);

    var offsetY:Float = data.height * -0.5;
    if (data.noteType == "path" || data.noteType == "hold")
    {
      offsetY += data.noteStyleOffsets[1];
    }
    targetY += offsetY;

    if (data.noteType != "receptor")
    {
      data.y += strumResultY[data.direction];
    }
    data.y = FlxMath.lerp(data.y, targetY, curVal);
    if (data.noteType == "receptor")
    {
      strumResultY[data.direction] = memory - data.y;
    }
    if (typeSubmod.value >= 0.5) data.scaleY2 *= currentValue;
    else
      data.scaleY *= currentValue;
  }

  override function noteMath(data:NoteData, strumLine:Strumline):Void
  {
    if (data.noteType == "receptor") return;
    if (doX)
    {
      doZoomX(data, currentValue, strumLine);
    }
    if (doY)
    {
      doZoomY(data, currentValue, strumLine);
    }
  }

  override function strumMath(data:NoteData, strumLine:Strumline):Void
  {
    if (doX)
    {
      doZoomX(data, currentValue, strumLine);
    }
    if (doY)
    {
      doZoomY(data, currentValue, strumLine);
    }
  }
}

class ZoomXModifier extends ZoomModifier
{
  public function new(name:String)
  {
    super(name);
    this.doY = false;
    displayName = "ZoomX";
  }
}

class ZoomYModifier extends ZoomModifier
{
  public function new(name:String)
  {
    super(name);
    this.doX = false;
    displayName = "ZoomY";
  }
}
