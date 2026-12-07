/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
// package org.allbinary.animation.caption
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CaptionAnimationHelperBase"
import "TimeDelayHelper"
import "TextAnimation"
import "StringUtil"
import "AnimationBehavior"
import "Animation"
import "NullAnimationFactory"
import "CaptionAnimation"
import "GameTickTimeDelayHelperFactory"
import "BasicColor"
import "Graphics"

public class CaptionAnimationHelper : CaptionAnimationHelperBase
{
public:
   TimeDelayHelper timeHelper;
   TextAnimation textAnimation;
   Animation captionAnimation;
   Animation animation;

   void jfields_CaptionAnimationHelper()
   {
      StringUtil jtemp1;
      NullAnimationFactory jtemp2;
    this.timeHelper = (TimeDelayHelper { }).jinit_TimeDelayHelper_1(620);
    jtemp1 = StringUtil_getInstance();
    this.textAnimation = (TextAnimation { }).jinit_TextAnimation_2(jtemp1.EMPTY_STRING, AnimationBehavior_getInstance());
    jtemp2 = NullAnimationFactory_getFactoryInstance();
    this.animation = jtemp2.getInstance1(0);
   }
   CaptionAnimationHelper jinit_CaptionAnimationHelper_5(Animation captionAnimation, int captionDx, int captionDy, int dx, int dy)
   {
      jinit_CaptionAnimationHelperBase_0();
      jfields_CaptionAnimationHelper();
      {
        this.captionAnimation = (CaptionAnimation { }).jinit_CaptionAnimation_6(captionAnimation, this.textAnimation, captionDx, captionDy, dx, dy);
      }
      return this;
   }
   virtual bool isShowing()
   {
        if (this.animation == this.captionAnimation) {
            return true;
        } else {
            return false;
        }
   }
   virtual void tick()
   {
      GameTickTimeDelayHelper jtemp3;
      NullAnimationFactory jtemp4;
        jtemp3 = GameTickTimeDelayHelperFactory_getInstance();
        if (this.timeHelper.isTime(jtemp3.startTime)) {
            jtemp4 = NullAnimationFactory_getFactoryInstance();
            this.animation = jtemp4.getInstance1(0);
        }
   }
   virtual void update(JString message, BasicColor basicColor)
   {
        this.textAnimation.setBasicColorP(basicColor);
        this.textAnimation.setText(message);
        this.animation = this.captionAnimation;
        this.timeHelper.setStartTimeTNT();
   }
   virtual void paintXY(Graphics graphics, int x, int y)
   {
        this.animation.paintXY(graphics, x, y);
   }
};


void CaptionAnimationHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


