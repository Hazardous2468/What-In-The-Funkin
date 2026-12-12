package funkin.play.modchartSystem.modifiers;

import funkin.play.notes.Strumline;
import funkin.play.notes.StrumlineNote;
import funkin.play.modchartSystem.NoteData;
import funkin.play.modchartSystem.modifiers.BaseModifier;
import funkin.play.PlayState;
import flixel.math.FlxMath;

class NoteSplashX extends Modifier
{
  public function new(name:String)
  {
    super(name, 0);
    notPercentage = true;
    unknown = false;
    splashMod = true;
    displayName = "NoteSplashX";
  }

  override function splashMath(data:NoteData, strumLine:Strumline):Void
  {
    if (data.noteType == "splash")
    {
      data.x += currentValue;
    }
  }
}

class NoteSplashY extends Modifier
{
  public function new(name:String)
  {
    super(name, 0);
    notPercentage = true;
    unknown = false;
    splashMod = true;
    displayName = "NoteSplashY";
  }

  override function splashMath(data:NoteData, strumLine:Strumline):Void
  {
    if (data.noteType == "splash") data.y += currentValue;
  }
}

class NoteSplashZ extends Modifier
{
  public function new(name:String)
  {
    super(name, 0);
    notPercentage = true;
    unknown = false;
    splashMod = true;
    displayName = "NoteSplashZ";
  }

  override function splashMath(data:NoteData, strumLine:Strumline):Void
  {
    if (data.noteType == "splash") data.z += currentValue;
  }
}

class NoteSplashAngleZ extends Modifier
{
  public function new(name:String)
  {
    super(name, 0);
    notPercentage = true;
    unknown = false;
    splashMod = true;
    displayName = "NoteSplashAngle";
  }

  override function splashMath(data:NoteData, strumLine:Strumline):Void
  {
    if (data.noteType == "splash") data.angleZ += currentValue;
  }
}

class NoteSplashAngleY extends Modifier
{
  public function new(name:String)
  {
    super(name, 0);
    notPercentage = true;
    unknown = false;
    splashMod = true;
    displayName = "NoteSplashAngleY";
  }

  override function splashMath(data:NoteData, strumLine:Strumline):Void
  {
    if (data.noteType == "splash") data.angleY += currentValue;
  }
}

class NoteSplashAngleX extends Modifier
{
  public function new(name:String)
  {
    super(name, 0);
    notPercentage = true;
    unknown = false;
    splashMod = true;
    displayName = "NoteSplashAngleX";
  }

  override function splashMath(data:NoteData, strumLine:Strumline):Void
  {
    if (data.noteType == "splash") data.angleX += currentValue;
  }
}

class NoteSplashAlpha extends Modifier
{
  public function new(name:String)
  {
    super(name, 0);
    notPercentage = true;
    unknown = false;
    splashMod = true;
    displayName = "NoteSplashAlpha";
    this.skipIfBaseValue = true;
  }

  override function splashMath(data:NoteData, strumLine:Strumline):Void
  {
    if (data.noteType == "splash") data.alpha -= currentValue;
  }
}
