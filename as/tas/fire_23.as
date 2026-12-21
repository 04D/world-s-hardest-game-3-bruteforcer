package TWHG3_AG_fla
{
   import adobe.utils.*;
   import flash.accessibility.*;
   import flash.desktop.*;
   import flash.display.*;
   import flash.errors.*;
   import flash.events.*;
   import flash.external.*;
   import flash.filters.*;
   import flash.geom.*;
   import flash.globalization.*;
   import flash.media.*;
   import flash.net.*;
   import flash.net.drm.*;
   import flash.printing.*;
   import flash.profiler.*;
   import flash.sampler.*;
   import flash.sensors.*;
   import flash.system.*;
   import flash.text.*;
   import flash.text.engine.*;
   import flash.text.ime.*;
   import flash.ui.*;
   import flash.utils.*;
   import flash.xml.*;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol154")]
   public dynamic class fire_23 extends MovieClip
   {
      
      public var f0:MovieClip;
      
      public var f1:MovieClip;
      
      public var f2:MovieClip;
      
      public var f3:MovieClip;
      
      public var f4:MovieClip;
      
      public var f5:MovieClip;
      
      public var f6:MovieClip;
      
      public var f7:MovieClip;
      
      public var f8:MovieClip;
      
      public var f9:MovieClip;
      
      public var i:Number;
      
      public function fire_23()
      {
         super();
         addFrameScript(0,this.frame1);
      }
      
      internal function frame1() : *
      {
         this.i = 0;
         while(this.i < 10)
         {
            this["f" + this.i].gotoAndPlay(Math.floor(Math.random() * this["f" + this.i].totalFrames + 1));
            ++this.i;
         }
      }
   }
}

