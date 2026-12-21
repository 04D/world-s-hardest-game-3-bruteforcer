package TWHG3_AG_fla
{
   import flash.display.MovieClip;
   import flash.events.Event;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol23")]
   public dynamic class AddictingGamesStinger_anim_5 extends MovieClip
   {
      
      public var originalFrameRate:*;
      
      public function AddictingGamesStinger_anim_5()
      {
         super();
         stop();
         MovieClip(parent).play();
      }
      
      public function resetFrameRate(param1:Event) : *
      {
         stage.frameRate = this.originalFrameRate;
      }
      
      internal function frame1() : *
      {
         MovieClip(parent).stop();
         this.originalFrameRate = stage.frameRate;
         stage.frameRate = 24;
         addEventListener(Event.REMOVED_FROM_STAGE,this.resetFrameRate);
      }
      
      internal function frame133() : *
      {
         stop();
         this.resetFrameRate(null);
         MovieClip(parent).play();
      }
   }
}

