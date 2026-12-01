package funkin.graphics;

import flixel.FlxCamera;
import flixel.FlxG;
import flixel.FlxSprite;
import flixel.graphics.FlxGraphic;
import flixel.graphics.frames.FlxFramesCollection;
import flixel.math.FlxAngle;
import flixel.math.FlxMath;
import flixel.math.FlxPoint;
import flixel.system.FlxAssets.FlxGraphicAsset;
import lime.math.Vector2;
import openfl.display.TriangleCulling;
import funkin.play.modchartSystem.ModConstants;
import openfl.geom.Vector3D;
import funkin.play.modchartSystem.NoteData;
import flixel.graphics.tile.FlxDrawTrianglesItem;

/*
  TODO:
  textureRepeat in updateTris instead of in draw. Can also mean the edit to drawTriangles for repeating textures is no longer needed (though still need to add culling lol so might as well keep it)
 */
class ZSpriteProjected extends ZSprite
{
  // Makes the mesh all wobbly!
  public var vibrateEffect:Float = 0.0;
  public var vertOffsetX:Array<Float> = [];
  public var vertOffsetY:Array<Float> = [];
  public var vertOffsetZ:Array<Float> = [];
  // If enabled, will apply 3D projection to this sprite. If disabled, renders like a normal sprite.
  public var projectionEnabled:Bool = true;
  // If true, will correct the texture distortion created when transforming in 3D
  public var doPerspectiveCorrection:Bool = true;
  // If set to true, will set this sprite to be culled if all the subdivision points are considered "too close" to the camera.
  public var cullIfTooClose:Bool = true;
  // If true, will repeat the texture in the draw call. Otherwise texture will be clamped
  public var textureRepeat:Bool = false;
  // When scaling the UV, will only show the current active frame (instead of showing the entire atlas). Currently not implemented.
  public var frameBorderCut:Bool = false;
  // The culling this sprite will use (positive, negative, always_positive, always_negative, always, never)
  public var cullMode:String = "none";
  public var angleX:Float = 0;
  public var angleY:Float = 0;

  var angleZ(get, set):Float;

  function get_angleZ():Float
  {
    return this.angle ?? 0;
  }

  function set_angleZ(n:Float):Float
  {
    this.angle = n;
    return this.angle;
  }

  var angleZWithOffset(get, never):Float;

  function get_angleZWithOffset():Float
  {
    return this.angleZ + angleAngularVelocityOffset;
  }

  // for group shit
  public var angleX2:Float = 0;
  public var angleY2:Float = 0;
  public var angleZ2:Float = 0;
  public var scaleZ:Float = 1;

  var scaleX(get, set):Float;

  function get_scaleX():Float
  {
    return this.scale?.x ?? 1;
  }

  function set_scaleX(n:Float):Float
  {
    this.scale.x = n;
    return this.scale.x;
  }

  var scaleY(get, set):Float;

  function get_scaleY():Float
  {
    return this.scale?.y ?? 1;
  }

  function set_scaleY(n:Float):Float
  {
    this.scale.y = n;
    return this.scale.y;
  }

  // 0 means no crop, 1 means fully crop, 0.5 means half cropped. The variable determines the direction of the crop (so crop right will start cropping from the right, leaving the left side).
  // Crop the sprite starting from the left.
  public var cropLeft(default, set):Float = 0;

  function set_cropLeft(n:Float):Float
  {
    this.cropLeft = FlxMath.bound(n, 0.0, 1.0);
    return this.cropLeft;
  }

  // Crop the sprite starting from the right.
  public var cropRight(default, set):Float = 0;

  function set_cropRight(n:Float):Float
  {
    this.cropRight = FlxMath.bound(n, 0.0, 1.0);
    return this.cropRight;
  }

  // Crop the sprite starting from the top.
  public var cropTop(default, set):Float = 0;

  function set_cropTop(n:Float):Float
  {
    this.cropTop = FlxMath.bound(n, 0.0, 1.0);
    return this.cropTop;
  }

  // Crop the sprite starting from the bottom.
  public var cropBottom(default, set):Float = 0;

  function set_cropBottom(n:Float):Float
  {
    this.cropBottom = FlxMath.bound(n, 0.0, 1.0);
    return this.cropBottom;
  }

  var skewY(get, set):Float;

  function get_skewY():Float
  {
    return this.skew?.y ?? 0;
  }

  function set_skewY(n:Float):Float
  {
    this.skew.y = n;
    return this.skew.y;
  }

  var skewX(get, set):Float;

  function get_skewX():Float
  {
    return this.skew?.x ?? 0;
  }

  function set_skewX(n:Float):Float
  {
    this.skew.x = n;
    return this.skew.x;
  }

  public var skewZ:Float = 0;
  // in %
  public var skewX_offset:Float = 0.5;
  public var skewY_offset:Float = 0.5;
  public var skewZ_offset:Float = 0.5;
  // Playfield Skewing
  public var skewX_playfield:Float = 0;
  public var skewY_playfield:Float = 0;
  public var skewZ_playfield:Float = 0;
  // in pixels
  public var playfieldSkewCenterX:Float = FlxG.width / 2;
  public var playfieldSkewCenterY:Float = FlxG.height / 2;
  public var playfieldSkewCenterZ:Float = 0;
  public var fovOffsetX:Float = 0;
  public var fovOffsetY:Float = 0;
  public var pivotOffsetX:Float = 0;
  public var pivotOffsetY:Float = 0;
  public var pivotOffsetZ:Float = 0;
  public var fov:Float = 90;
  // custom setter to prevent values below 0, cuz otherwise we'll divide by 0!
  public var subdivisions(default, set):Int = 2;

  function set_subdivisions(value:Int):Int
  {
    if (subdivisions == value) return subdivisions;

    if (value < 0) value = 0;
    subdivisions = value;
    setUp();
    return subdivisions;
  }

  // The depth of this object (width, length, depth). Defaults to 0 cuz... well... we can only really do flat planes lol
  public var depth:Float = 0;

  /**
   * A `Vector` of floats where each pair of numbers is treated as a coordinate location (an x, y pair).
   */
  public var vertices:DrawData<Float> = new DrawData<Float>();

  /**
   * A `Vector` of integers or indexes, where every three indexes define a triangle.
   */
  public var indices:DrawData<Int> = new DrawData<Int>();

  /**
   * A `Vector` of normalized coordinates used to apply texture mapping.
   */
  public var uvtData:DrawData<Float> = new DrawData<Float>();

  public function new(?x:Float = 0, ?y:Float = 0, ?simpleGraphic:FlxGraphicAsset)
  {
    super(x, y, simpleGraphic);
    if (simpleGraphic != null) setUp();
    this.active = true;
  }

  public function setUp():Void
  {
    var nextRow:Int = (subdivisions + 1 + 1);
    updateColorTransform();
    var noteIndices:Array<Int> = [];
    for (x in 0...subdivisions + 1)
    {
      for (y in 0...subdivisions + 1)
      {
        // indices are created from top to bottom, going along the x axis each cycle.
        var funny:Int = y + (x * nextRow);
        noteIndices.push(0 + funny);
        noteIndices.push(nextRow + funny);
        noteIndices.push(1 + funny);

        noteIndices.push(nextRow + funny);
        noteIndices.push(nextRow + 1 + funny);
        noteIndices.push(1 + funny);
      }
    }
    indices = new DrawData<Int>(noteIndices.length, true, noteIndices);

    for (x in 0...subdivisions + 2) // x
    {
      for (y in 0...subdivisions + 2) // y
      {
        vertOffsetX.push(0);
        vertOffsetY.push(0);
        vertOffsetZ.push(0);
      }
    }
    updateTris();
  }

  public var uvScale:Vector2 = new Vector2(1.0, 1.0);
  public var uvScaleOffset:Vector2 = new Vector2(0.5, 0.5); // scale from center
  public var uvOffset:Vector2 = new Vector2(0.0, 0.0);

  var destroying:Bool = false;
  var cullCounter:Int = 0;
  var curRotationAmount:Float = 0; // Keep track of our current rotation for scale and skew to work correctly.

  /**
   * The function which will update all the vertex and UV data.
   */
  public function updateTris():Void
  {
    if (destroying) return;

    // TODO: Improve how this gets applied!
    var wasAlreadyFlipped_X:Bool = flipX;
    var wasAlreadyFlipped_Y:Bool = flipY;

    var needsFlipX:Bool = false;
    var needsFlipY:Bool = false;
    switch (cullMode)
    {
      case "always_positive" | "always_negative":
        needsFlipX = cullMode == "always_positive" ? true : false;
        needsFlipY = cullMode == "always_positive" ? true : false;

        var xFlipCheck_vertTopLeftX = vertices[0];
        var xFlipCheck_vertBottomRightX = vertices[vertices.length - 1 - 1];
        if (!wasAlreadyFlipped_X)
        {
          if (xFlipCheck_vertTopLeftX >= xFlipCheck_vertBottomRightX)
          {
            needsFlipX = !needsFlipX;
          }
        }
        else
        {
          if (xFlipCheck_vertTopLeftX < xFlipCheck_vertBottomRightX)
          {
            needsFlipX = !needsFlipX;
          }
        }
        // y check
        if (!wasAlreadyFlipped_Y)
        {
          xFlipCheck_vertTopLeftX = vertices[1];
          xFlipCheck_vertBottomRightX = vertices[vertices.length - 1];
          if (xFlipCheck_vertTopLeftX >= xFlipCheck_vertBottomRightX)
          {
            needsFlipY = !needsFlipY;
          }
        }
        else
        {
          xFlipCheck_vertTopLeftX = vertices[1];
          xFlipCheck_vertBottomRightX = vertices[vertices.length - 1];
          if (xFlipCheck_vertTopLeftX < xFlipCheck_vertBottomRightX)
          {
            needsFlipY = !needsFlipY;
          }
        }
    }

    var w:Float = this.frame.frame.width;
    var h:Float = this.frame.frame.height;

    var offsetX:Float = this.frame.offset.x * scaleX;
    var offsetScaledX:Float = (frameWidth - w) * (scaleX - 1) / 2;

    var offsetY:Float = this.frame.offset.y * scaleY;
    var offsetScaledY:Float = (frameHeight - h) * (scaleY - 1) / 2;

    culled = false;
    cullCounter = 0; // If every point triggers the "too close to camera" check, then we cull this sprite.
    var cullCounterCap:Int = (subdivisions + 2) * (subdivisions + 2);

    var i:Int = 0;
    for (x in 0...subdivisions + 2) // x
    {
      for (y in 0...subdivisions + 2) // y
      {
        curRotationAmount = 0;

        // Setup point
        var point3D:Vector3D = new Vector3D(0, 0, 0);
        point3D.x = (w / (subdivisions + 1)) * x;
        point3D.y = (h / (subdivisions + 1)) * y;

        // Animation frame offset stuff
        point3D.x += offsetX - offsetScaledX;
        point3D.y += offsetY - offsetScaledY;

        var xPercent:Float = x / (subdivisions + 1);
        var yPercent:Float = y / (subdivisions + 1);

        // Apply vibrate effect
        if (vibrateEffect != 0)
        {
          point3D.x += FlxG.random.float(-1, 1) * vibrateEffect;
          point3D.y += FlxG.random.float(-1, 1) * vibrateEffect;
          point3D.z += FlxG.random.float(-1, 1) * vibrateEffect;
        }

        // Apply curVertOffsets
        var curVertOffsetX:Float = 0;
        var curVertOffsetY:Float = 0;
        var curVertOffsetZ:Float = 0;

        if (i < vertOffsetX.length)
        {
          curVertOffsetX = vertOffsetX[i];
        }
        if (i < vertOffsetY.length)
        {
          curVertOffsetY = vertOffsetY[i];
        }
        if (i < vertOffsetZ.length)
        {
          curVertOffsetZ = vertOffsetZ[i];
        }

        point3D.x += curVertOffsetX;
        point3D.y += curVertOffsetY;
        point3D.z += curVertOffsetZ;

        if (spinAngle != 0)
        {
          point3D = applyRotZ(point3D, xPercent, yPercent, frameWidth, frameHeight, spinAngle);
        }

        point3D = applyCrop(point3D, w, h);

        point3D = applyScale(point3D, xPercent, yPercent, w, h, false);

        point3D = applyFlip(point3D, xPercent, yPercent);
        point3D = applyRotation(point3D, xPercent, yPercent);

        point3D = applySkew(point3D, xPercent, yPercent, w, h);

        // scale2
        point3D = applyScale(point3D, xPercent, yPercent, w, h, true);

        // Apply offset here before it gets affected by z projection!
        point3D.x -= offset.x;
        point3D.y -= offset.y;
        point3D = applyPerspective(point3D, xPercent, yPercent);
        if (cullCounter >= cullCounterCap) culled = true;

        vertices[i * 2] = point3D.x;
        vertices[i * 2 + 1] = point3D.y;

        if (culled) return; // Just stop if we are culled.

        if (needsFlipX)
        {
          xPercent = 1 - xPercent;
        }
        if (needsFlipY)
        {
          yPercent = 1 - yPercent;
        }

        /* Updating the UV mapping! */
        var uvX:Float = xPercent;
        var uvY:Float = yPercent;

        var curFrame = this.frame;
        uvX = FlxMath.remapToRange(xPercent, 0, 1, curFrame.uv.left, curFrame.uv.right);
        uvY = FlxMath.remapToRange(yPercent, 0, 1, curFrame.uv.top, curFrame.uv.bottom);

        // todo: add repeat texture to here (using %) instead so that we can use frameBorderCut to determine if we repeat the entire atlas, or just the current frame
        // 2026 me here, idk if this is possible cuz will need a vert for every time the texture repeats. Would have to be handled via shader instead :(

        // crop
        uvX *= (1 - cropLeft);

        uvX -= 1 * (1 - cropLeft);
        uvX *= (1.0 - cropRight / (1.0 - cropLeft));
        uvX += 1 * (1 - cropLeft);

        uvY *= (1 - cropTop);

        uvY -= 1 * (1 - cropTop);
        uvY *= (1.0 - cropBottom / (1.0 - cropTop));
        uvY += 1 * (1 - cropTop);

        // uv scale
        uvX -= uvScaleOffset.x;
        uvY -= uvScaleOffset.y;

        uvX *= uvScale.x;
        uvY *= uvScale.y;

        uvX += uvScaleOffset.x;
        uvY += uvScaleOffset.y;

        // uv offset
        uvX += uvOffset.x;
        uvY += uvOffset.y;

        // map it
        uvtData[i * 3] = uvX; // u
        uvtData[i * 3 + 1] = uvY; // v
        uvtData[i * 3 + 2] = (doPerspectiveCorrection ? 1 / Math.max(0.0001, -point3D.z) : 1.0); // t

        i++;
      }
    }
  }

  override public function loadGraphic(graphic:FlxGraphicAsset, animated = false, frameWidth = 0, frameHeight = 0, unique = false, ?key:String):FlxSprite
  {
    super.loadGraphic(graphic, animated, frameWidth, frameHeight, unique, key);
    setUp();
    return this;
  }

  override function set_frames(Frames:FlxFramesCollection):FlxFramesCollection
  {
    super.set_frames(Frames);
    setUp();
    return Frames;
  }

  /**
   * A `Vector` representing each vertex colour. Doesn't do anything though but is needed to avoid a crash when changing colors
   */
  public var colors:DrawData<Int> = new DrawData<Int>();

  var culled:Bool = false;

  @:access(flixel.FlxCamera)
  override public function draw():Void
  {
    if (destroying) return;
    if (!projectionEnabled)
    {
      super.draw();
    }
    else
    {
      var culling = TriangleCulling.NONE;
      switch (cullMode)
      {
        case "positive" | "front":
          culling = TriangleCulling.POSITIVE;
        case "negative" | "back":
          culling = TriangleCulling.NEGATIVE;
        case "always":
          culled = true;
      }

      if (dirty) this.updateTris();

      if (culled || alpha < 0 || vertices == null || indices == null || graphic == null || uvtData == null || _point == null || offset == null)
      {
        return;
      }
      var alphaMemory:Float = this.alpha;
      for (camera in cameras)
      {
        if (!camera.visible || !camera.exists) continue;
        // if (!isOnScreen(camera)) continue; // TODO: Update this code to make it work properly.
        alpha = alphaMemory * camera.alpha; // Fix for drawTriangles not fading with camera
        // getScreenPosition(_point, camera).subtractPoint(offset);
        getScreenPosition(_point, camera);
        camera.drawTriangles(graphic, vertices, indices, uvtData, colors, _point, blend, textureRepeat, antialiasing, colorTransform, shader, culling);
      }
      this.alpha = alphaMemory;

      #if FLX_DEBUG
      if (FlxG.debugger.drawDebug) drawDebug();
      #end
    }
  }

  override public function destroy():Void
  {
    destroying = true;
    vertices = null;
    indices = null;
    uvtData = null;
    super.destroy();
  }

  /**
   * A function that applies parameters from NoteData to this sprite.
   * This function extends of the original ZSprite.hx function, adding support for angleX, angleY, scaleZ, skewZ, and playfield skewing.
   * @param data The NoteData that will be used.
   * @param applyFake3D If true, then this sprite will change it's scale based on angleX and angleY to try and mimic 3D.
   */
  override public function applyNoteData(data:NoteData, applyFake3D:Bool = false):Void
  {
    super.applyNoteData(data, applyFake3D);
    this.skewZ = data.skewZ;
    this.skewX_playfield = data.skewX_playfield;
    this.skewY_playfield = data.skewY_playfield;
    this.skewZ_playfield = data.skewZ_playfield;

    this.angleX = data.angleX;
    this.angleY = data.angleY;

    this.scaleZ = data.scaleZ;
  }

  public function applyCrop(pos:Vector3D, w:Float, h:Float):Vector3D
  {
    // right
    pos.x *= (1.0 - cropRight / (1.0 - cropLeft));

    // left
    pos.x -= w;
    pos.x *= (1.0 - cropLeft);
    pos.x += w;

    // bottom
    pos.y *= (1.0 - cropBottom / (1.0 - cropTop));

    // top
    pos.y -= h;
    pos.y *= (1.0 - cropTop);
    pos.y += h;

    return pos;
  }

  public function applyScale(pos:Vector3D, xPercent:Float, yPercent:Float, w:Float, h:Float, isScale2:Bool = false):Vector3D
  {
    if (curRotationAmount != 0)
    {
      var rotateModPivotPoint:Vector2 = new Vector2(0.5, 0.5);
      var thing:Vector2 = ModConstants.rotateAround(rotateModPivotPoint, new Vector2(xPercent, yPercent), curRotationAmount);

      xPercent = thing.x;
      yPercent = thing.y;
    }

    xPercent = FlxMath.remapToRange(xPercent, 0, 1, cropLeft, 1 - cropRight);
    yPercent = FlxMath.remapToRange(yPercent, 0, 1, cropTop, 1 - cropBottom);

    var newWidth:Float = ((isScale2 ? scaleX2 : scaleX) - 1) * (xPercent - 0.5);
    var newHeight:Float = ((isScale2 ? scaleY2 : scaleY) - 1) * (yPercent - 0.5);
    if (isScale2)
    {
      newWidth *= scaleX;
      newHeight *= scaleY;
    }

    if (newWidth == 0 && newHeight == 0) return pos;
    else
    {
      pos.x += (newWidth) * w;
      pos.y += (newHeight) * h;
      return pos;
    }
  }

  public var offsetBeforeRotation:FlxPoint = new FlxPoint(0, 0);
  public var preRotationMoveX:Float = 0;
  public var preRotationMoveY:Float = 0;
  public var preRotationMoveZ:Float = 0;

  var skewOffsetFix:Float = 0.5;

  public function applySkew(pos:Vector3D, xPercent:Float, yPercent:Float, w:Float, h:Float):Vector3D
  {
    var point3D:Vector3D = new Vector3D(pos.x, pos.y, pos.z);

    var skewPosX:Float = this.x + this.x2 - offset.x;
    var skewPosY:Float = this.y + this.y2 - offset.y;

    skewPosX += (w) / 2;
    skewPosY += (h) / 2;

    var rotateModPivotPoint:Vector2 = new Vector2(0.5, 0.5); // to skew from center
    var thing:Vector2 = ModConstants.rotateAround(
      rotateModPivotPoint,
      new Vector2(xPercent, yPercent),
      curRotationAmount
    ); // to fix incorrect skew when rotated

    // For some reason, we need a 0.5 offset for this for it to be centered???????????????????
    var xPercent_SkewOffset:Float = thing.x - skewY_offset - skewOffsetFix;
    var yPercent_SkewOffset:Float = thing.y - skewX_offset - skewOffsetFix;
    // Keep math the same as skewedsprite for parity reasons.
    if (skewX != 0) // Small performance boost from this if check to avoid the tan math lol?
      point3D.x += yPercent_SkewOffset * Math.tan(skewX * FlxAngle.TO_RAD) * h * scaleY;
    if (skewY != 0) //
      point3D.y += xPercent_SkewOffset * Math.tan(skewY * FlxAngle.TO_RAD) * w * scaleX;

    // the %, followed by the position moved to the center of the sprite, then moved based off screen center (playfield center in future)
    var playfieldSkewOffset_Y:Float = ((thing.x - 0.5) * (h * scaleY)) + skewPosX - (playfieldSkewCenterX);
    var playfieldSkewOffset_X:Float = ((thing.y - 0.5) * (w * scaleX)) + skewPosY - (playfieldSkewCenterY);

    if (skewX_playfield != 0) point3D.x += playfieldSkewOffset_X * Math.tan(skewX_playfield * FlxAngle.TO_RAD);
    if (skewY_playfield != 0) point3D.y += playfieldSkewOffset_Y * Math.tan(skewY_playfield * FlxAngle.TO_RAD);

    // z SKEW ?

    if (skewZ != 0) point3D.z += yPercent_SkewOffset * Math.tan(skewZ * FlxAngle.TO_RAD) * h * scaleY;
    var playfieldSkewOffset_Z:Float = ((thing.y - 0.5) * (w * scaleX)) + skewPosY - (playfieldSkewCenterY);
    if (skewZ_playfield != 0) point3D.z += playfieldSkewOffset_Z * Math.tan(skewZ_playfield * FlxAngle.TO_RAD);

    return point3D;
  }

  function applyRotX(pos:Vector3D, xPercent, yPercent, w:Float, h:Float, degrees:Float):Vector3D
  {
    if (degrees == 0) return pos;
    var rotateModPivotPoint:Vector2 = new Vector2(0, h / 2);
    rotateModPivotPoint.x += pivotOffsetZ;
    rotateModPivotPoint.y += pivotOffsetY;
    var thing:Vector2 = ModConstants.rotateAround(rotateModPivotPoint, new Vector2(pos.z, pos.y), degrees);
    pos.z = thing.x;
    pos.y = thing.y;
    return pos;
  }

  function applyRotY(pos:Vector3D, xPercent, yPercent, w:Float, h:Float, degrees:Float):Vector3D
  {
    if (degrees == 0) return pos;
    var rotateModPivotPoint:Vector2 = new Vector2(w / 2, 0);
    rotateModPivotPoint.x += pivotOffsetX;
    rotateModPivotPoint.y += pivotOffsetZ;
    var thing:Vector2 = ModConstants.rotateAround(rotateModPivotPoint, new Vector2(pos.x, pos.z), degrees);
    pos.x = thing.x;
    pos.z = thing.y;
    return pos;
  }

  function applyRotZ(pos:Vector3D, xPercent, yPercent, w:Float, h:Float, degrees:Float):Vector3D
  {
    if (degrees == 0) return pos;
    curRotationAmount += degrees;
    var rotateModPivotPoint:Vector2 = new Vector2(w / 2, h / 2);
    rotateModPivotPoint.x += pivotOffsetX;
    rotateModPivotPoint.y += pivotOffsetY;
    var thing:Vector2 = ModConstants.rotateAround(rotateModPivotPoint, new Vector2(pos.x, pos.y), degrees);
    pos.x = thing.x;
    pos.y = thing.y;
    return pos;
  }

  public function applyFlip(pos:Vector3D, xPercent:Float = 0, yPercent:Float = 0):Vector3D
  {
    var w:Float = frameWidth;
    var h:Float = frameHeight;

    if (flipX)
    {
      pos = applyRotY(pos, xPercent, yPercent, w, h, 180);
    }
    if (flipY)
    {
      pos = applyRotX(pos, xPercent, yPercent, w, h, 180);
    }

    return pos;
  }

  // EDIT THIS ARRAY TO CHANGE HOW ROTATION IS APPLIED!
  public var rotationOrder:Array<String> = ["z", "y", "x"];

  public function applyRotation(pos:Vector3D, xPercent:Float = 0, yPercent:Float = 0, ?rotationOrderOverride:Array<String>):Vector3D
  {
    if (rotationOrderOverride == null) rotationOrderOverride = rotationOrder;
    var w:Float = frameWidth;
    var h:Float = frameHeight;

    var pos_modified:Vector3D = new Vector3D(pos.x, pos.y, pos.z);

    pos_modified.x -= offsetBeforeRotation.x;
    pos_modified.y -= offsetBeforeRotation.y;
    pos_modified.x += preRotationMoveX;
    pos_modified.y += preRotationMoveY;
    pos_modified.z += preRotationMoveZ;

    for (i in 0...rotationOrderOverride.length)
    {
      switch (rotationOrderOverride[i])
      {
        case "specialz":
          pos_modified = applyRotZ(pos_modified, xPercent, yPercent, w, h, spinAngle);

        case "x":
          pos_modified = applyRotX(pos_modified, xPercent, yPercent, w, h, angleX);
        case "y":
          pos_modified = applyRotY(pos_modified, xPercent, yPercent, w, h, angleY);
        case "z":
          pos_modified = applyRotZ(pos_modified, xPercent, yPercent, w, h, angleZWithOffset);

        case "x2":
          pos_modified = applyRotX(pos_modified, xPercent, yPercent, w, h, angleX2);
        case "y2":
          pos_modified = applyRotY(pos_modified, xPercent, yPercent, w, h, angleY2);
        case "z2":
          pos_modified = applyRotZ(pos_modified, xPercent, yPercent, w, h, angleZ2);
      }
    }

    return pos_modified;
  }

  public function applyPerspective(pos:Vector3D, xPercent:Float = 0, yPercent:Float = 0):Vector3D
  {
    var pos_modified:Vector3D = new Vector3D(pos.x, pos.y, pos.z);

    if (projectionEnabled)
    {
      pos_modified.x += this.x + this.x2;
      pos_modified.y += this.y + this.y2;
      pos_modified.z += this.z + this.z2;
      pos_modified.x += fovOffsetX;
      pos_modified.y += fovOffsetY;
      pos_modified.z *= 0.001;

      if (cullIfTooClose)
      {
        var newz:Float = pos_modified.z;
        newz *= FlxMath.lerp(0, 1, ModConstants.FOV / 90);
        // Too close to camera!
        if (newz > ModConstants.zNear + ModConstants.tooCloseToCameraFix)
        {
          cullCounter += 1;
        }
      }

      pos_modified = ModConstants.perspectiveMath(pos_modified, 0, 0, perspectiveCenterOffset);

      pos_modified.x -= this.x + this.x2;
      pos_modified.y -= this.y + this.y2;
      pos_modified.z -= (this.z + this.z2) * 0.001;

      pos_modified.x -= fovOffsetX;
      pos_modified.y -= fovOffsetY;
    }
    return pos_modified;
  }
}
