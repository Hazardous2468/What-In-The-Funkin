package funkin.play.modchartSystem.modifiers;

import funkin.play.notes.Strumline;
import funkin.play.notes.StrumlineNote;
import funkin.play.modchartSystem.NoteData;
import funkin.play.modchartSystem.modifiers.BaseModifier;
import funkin.play.PlayState;
import flixel.math.FlxMath;
import lime.math.Vector4;

// Culling mods. 0 is no cull (normal), 1 for cull backside, -1 for cull frontside

class CullAllModifier extends Modifier
{
  public function new(name:String)
  {
    super(name, 0);
    unknown = false;
    strumsMod = true;
    displayName = "Cull";
    modPriority = 0;
  }

  override function strumMath(data:NoteData, strumLine:Strumline):Void
  {
    if (currentValue > 2)
    {
      data.whichStrumNote.strumExtraModData.cullMode = "always_negative";
      data.whichStrumNote.strumExtraModData.cullModeSustain = Preferences.downscroll ? "always_negative" : "always_positive";
      data.whichStrumNote.strumExtraModData.cullModeNotes = "always_negative";
      data.whichStrumNote.strumExtraModData.cullModeNoteSplash = "always_negative";
      data.whichStrumNote.strumExtraModData.cullModeHoldCover = "always_negative";
      return;
    }
    else if (currentValue < -2)
    {
      data.whichStrumNote.strumExtraModData.cullMode = "always_positive";
      data.whichStrumNote.strumExtraModData.cullModeSustain = Preferences.downscroll ? "always_positive" : "always_negative";
      data.whichStrumNote.strumExtraModData.cullModeNotes = "always_positive";
      data.whichStrumNote.strumExtraModData.cullModeNoteSplash = "always_positive";
      data.whichStrumNote.strumExtraModData.cullModeHoldCover = "always_positive";
      return;
    }
    else if (currentValue > 0)
    {
      data.whichStrumNote.strumExtraModData.cullMode = "negative";
      data.whichStrumNote.strumExtraModData.cullModeSustain = Preferences.downscroll ? "negative" : "positive";
      data.whichStrumNote.strumExtraModData.cullModeNotes = "negative";
      data.whichStrumNote.strumExtraModData.cullModeNoteSplash = "negative";
      data.whichStrumNote.strumExtraModData.cullModeHoldCover = "negative";
      return;
    }
    else if (currentValue < 0)
    {
      data.whichStrumNote.strumExtraModData.cullMode = "positive";
      data.whichStrumNote.strumExtraModData.cullModeSustain = Preferences.downscroll ? "positive" : "negative";
      data.whichStrumNote.strumExtraModData.cullModeNotes = "positive";
      data.whichStrumNote.strumExtraModData.cullModeNoteSplash = "positive";
      data.whichStrumNote.strumExtraModData.cullModeHoldCover = "positive";
      return;
    }
    else
    {
      data.whichStrumNote.strumExtraModData.cullMode = "none";
      data.whichStrumNote.strumExtraModData.cullModeSustain = "none";
      data.whichStrumNote.strumExtraModData.cullModeNotes = "none";
      data.whichStrumNote.strumExtraModData.cullModeNoteSplash = "none";
      data.whichStrumNote.strumExtraModData.cullModeHoldCover = "none";
      return;
    }
  }
}

class CullNotesModifier extends Modifier
{
  public function new(name:String)
  {
    super(name, 0);
    unknown = false;
    strumsMod = true;
    modPriority = -1;
    displayName = "CullNotes";
  }

  override function strumMath(data:NoteData, strumLine:Strumline):Void
  {
    if (currentValue > 2)
    {
      data.whichStrumNote.strumExtraModData.cullModeNotes = "always_negative";
      return;
    }
    else if (currentValue < -2)
    {
      data.whichStrumNote.strumExtraModData.cullModeNotes = "always_positive";
      return;
    }
    else if (currentValue > 0)
    {
      data.whichStrumNote.strumExtraModData.cullModeNotes = "negative";
      return;
    }
    else if (currentValue < 0)
    {
      data.whichStrumNote.strumExtraModData.cullModeNotes = "positive";
      return;
    }
    else
    {
      data.whichStrumNote.strumExtraModData.cullModeNotes = "none";
      return;
    }
  }
}

class CullSustainModifier extends Modifier
{
  public function new(name:String)
  {
    super(name, 0);
    unknown = false;
    strumsMod = true;
    modPriority = -1;
    displayName = "CullHolds";
  }

  override function strumMath(data:NoteData, strumLine:Strumline):Void
  {
    if (currentValue > 2)
    {
      data.whichStrumNote.strumExtraModData.cullModeSustain = Preferences.downscroll ? "always_negative" : "always_positive";
      return;
    }
    else if (currentValue < -2)
    {
      data.whichStrumNote.strumExtraModData.cullModeSustain = Preferences.downscroll ? "always_positive" : "always_negative";
      return;
    }
    else if (currentValue > 0)
    {
      data.whichStrumNote.strumExtraModData.cullModeSustain = Preferences.downscroll ? "negative" : "positive";
      return;
    }
    else if (currentValue < 0)
    {
      data.whichStrumNote.strumExtraModData.cullModeSustain = Preferences.downscroll ? "positive" : "negative";
      return;
    }
    else
    {
      data.whichStrumNote.strumExtraModData.cullModeSustain = "none";
      return;
    }
  }
}

class CullArrowPathModifier extends Modifier
{
  public function new(name:String)
  {
    super(name, 0);
    unknown = false;
    strumsMod = true;
    modPriority = -1;
    displayName = "CullPaths";
  }

  override function strumMath(data:NoteData, strumLine:Strumline):Void
  {
    if (currentValue > 2)
    {
      data.whichStrumNote.strumExtraModData.cullModeArrowpath = "always_negative";
      return;
    }
    else if (currentValue < -2)
    {
      data.whichStrumNote.strumExtraModData.cullModeArrowpath = "always_positive";
      return;
    }
    else if (currentValue > 0)
    {
      data.whichStrumNote.strumExtraModData.cullModeArrowpath = "negative";
      return;
    }
    else if (currentValue < 0)
    {
      data.whichStrumNote.strumExtraModData.cullModeArrowpath = "positive";
      return;
    }
    else
    {
      data.whichStrumNote.strumExtraModData.cullModeArrowpath = "none";
      return;
    }
  }
}

class CullStrumModifier extends Modifier
{
  public function new(name:String)
  {
    super(name, 0);
    unknown = false;
    strumsMod = true;
    modPriority = -1;
    displayName = "CullStrums";
  }

  override function strumMath(data:NoteData, strumLine:Strumline):Void
  {
    if (currentValue > 2)
    {
      data.whichStrumNote.strumExtraModData.cullMode = "always_negative";
      return;
    }
    else if (currentValue < -2)
    {
      data.whichStrumNote.strumExtraModData.cullMode = "always_positive";
      return;
    }
    else if (currentValue > 0)
    {
      data.whichStrumNote.strumExtraModData.cullMode = "negative";
      return;
    }
    else if (currentValue < 0)
    {
      data.whichStrumNote.strumExtraModData.cullMode = "positive";
      return;
    }
    else
    {
      data.whichStrumNote.strumExtraModData.cullMode = "none";
      return;
    }
  }
}

class CullNoteSplashModifier extends Modifier
{
  public function new(name:String)
  {
    super(name, 0);
    unknown = false;
    strumsMod = true;
    modPriority = -1;
    displayName = "CullNoteSplashes";
  }

  override function strumMath(data:NoteData, strumLine:Strumline):Void
  {
    if (currentValue > 2)
    {
      data.whichStrumNote.strumExtraModData.cullModeNoteSplash = "always_negative";
      return;
    }
    else if (currentValue < -2)
    {
      data.whichStrumNote.strumExtraModData.cullModeNoteSplash = "always_positive";
      return;
    }
    else if (currentValue > 0)
    {
      data.whichStrumNote.strumExtraModData.cullModeNoteSplash = "negative";
      return;
    }
    else if (currentValue < 0)
    {
      data.whichStrumNote.strumExtraModData.cullModeNoteSplash = "positive";
      return;
    }
    else
    {
      data.whichStrumNote.strumExtraModData.cullModeNoteSplash = "none";
      return;
    }
  }
}

class CullHoldCoverModifier extends Modifier
{
  public function new(name:String)
  {
    super(name, 0);
    unknown = false;
    strumsMod = true;
    modPriority = -1;
    displayName = "CullHoldCovers";
  }

  override function strumMath(data:NoteData, strumLine:Strumline):Void
  {
    if (currentValue > 2)
    {
      data.whichStrumNote.strumExtraModData.cullModeHoldCover = "always_negative";
      return;
    }
    else if (currentValue < -2)
    {
      data.whichStrumNote.strumExtraModData.cullModeHoldCover = "always_positive";
      return;
    }
    else if (currentValue > 0)
    {
      data.whichStrumNote.strumExtraModData.cullModeHoldCover = "negative";
      return;
    }
    else if (currentValue < 0)
    {
      data.whichStrumNote.strumExtraModData.cullModeHoldCover = "positive";
      return;
    }
    else
    {
      data.whichStrumNote.strumExtraModData.cullModeHoldCover = "none";
      return;
    }
  }
}
