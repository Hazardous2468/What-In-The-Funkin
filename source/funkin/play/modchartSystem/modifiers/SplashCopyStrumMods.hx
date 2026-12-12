package funkin.play.modchartSystem.modifiers;

import funkin.play.notes.Strumline;
import funkin.play.notes.StrumlineNote;
import funkin.play.modchartSystem.NoteData;
import funkin.play.modchartSystem.modifiers.BaseModifier;
import funkin.play.PlayState;
import flixel.math.FlxMath;

class NoteSplashCopyStrumScaleMod extends Modifier
{
  public function new(name:String)
  {
    super(name, 1);
    modPriority = 400;
    unknown = false;
    specialMod = true;
    this.setBaseValue(1, true);
    this.currentValue = 1;
    displayName = "NoteSplashCopiesStrumScale";
  }

  override function specialMath(lane:Int, strumLine:Strumline):Void
  {
    final whichStrum:StrumlineNote = strumLine.getByIndex(lane);
    whichStrum.strumExtraModData.splashCopyStrumScale = currentValue >= 0.5;
  }
}

class NoteSplashCopyStrumSkewMod extends Modifier
{
  public function new(name:String)
  {
    super(name, 1);
    modPriority = 400;
    unknown = false;
    specialMod = true;
    this.setBaseValue(1, true);
    this.currentValue = 1;
    displayName = "NoteSplashCopiesStrumSkew";
  }

  override function specialMath(lane:Int, strumLine:Strumline):Void
  {
    final whichStrum:StrumlineNote = strumLine.getByIndex(lane);
    whichStrum.strumExtraModData.splashCopyStrumSkew = currentValue >= 0.5;
  }
}

class NoteSplashCopyStrumAngleXMod extends Modifier
{
  public function new(name:String)
  {
    super(name, 1);
    modPriority = 400;
    unknown = false;
    specialMod = true;
    this.setBaseValue(1, true);
    this.currentValue = 1;
    displayName = "NoteSplashCopiesStrumAngleX";
  }

  override function specialMath(lane:Int, strumLine:Strumline):Void
  {
    final whichStrum:StrumlineNote = strumLine.getByIndex(lane);
    whichStrum.strumExtraModData.splashCopyStrumAngleX = currentValue >= 0.5;
  }
}

class NoteSplashCopyStrumAngleYMod extends Modifier
{
  public function new(name:String)
  {
    super(name, 1);
    modPriority = 400;
    unknown = false;
    specialMod = true;
    this.setBaseValue(1, true);
    this.currentValue = 1;
    displayName = "NoteSplashCopiesStrumAngleY";
  }

  override function specialMath(lane:Int, strumLine:Strumline):Void
  {
    final whichStrum:StrumlineNote = strumLine.getByIndex(lane);
    whichStrum.strumExtraModData.splashCopyStrumAngleY = currentValue >= 0.5;
  }
}

class NoteSplashCopyStrumAngleZMod extends Modifier
{
  public function new(name:String)
  {
    super(name, 1);
    modPriority = 400;
    unknown = false;
    specialMod = true;
    displayName = "NoteSplashCopiesStrumAngleZ";
  }

  override function specialMath(lane:Int, strumLine:Strumline):Void
  {
    final whichStrum:StrumlineNote = strumLine.getByIndex(lane);
    whichStrum.strumExtraModData.splashCopyStrumAngleZ = currentValue >= 0.5;
  }
}

class HoldCoverCopyStrumScaleMod extends Modifier
{
  public function new(name:String)
  {
    super(name, 1);
    modPriority = 400;
    unknown = false;
    specialMod = true;
    this.setBaseValue(1, true);
    this.currentValue = 1;
    displayName = "HoldCoverCopiesStrumScale";
  }

  override function specialMath(lane:Int, strumLine:Strumline):Void
  {
    final whichStrum:StrumlineNote = strumLine.getByIndex(lane);
    whichStrum.strumExtraModData.holdCoverCopyStrumScale = currentValue >= 0.5;
  }
}
