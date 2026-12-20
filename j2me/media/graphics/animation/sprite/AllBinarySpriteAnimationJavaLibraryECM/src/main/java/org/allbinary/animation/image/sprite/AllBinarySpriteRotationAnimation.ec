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
// package org.allbinary.animation.image.sprite
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "HackRotationSpriteIndexedAnimation"
import "AngleInfo"
import "AngleFactory"
import "Sprite"
import "Image"
import "AnimationBehavior"
import "MathAngle"
import "Direction"

public class AllBinarySpriteRotationAnimation : HackRotationSpriteIndexedAnimation
{
public:
   AllBinarySpriteRotationAnimation jinit_AllBinarySpriteRotationAnimation_3(Sprite sprite, Image image, AnimationBehavior animationBehavior)
   {
      AngleFactory jtemp1;
      {
        jtemp1 = AngleFactory_getInstance();
        jinit_HackRotationSpriteIndexedAnimation_4(sprite, image, AngleInfo_getInstance1(((short) (((int) jtemp1.TOTAL_ANGLE) / sprite.getRawFrameCount_0()))), animationBehavior);
        this.angleInfo.adjustAngle(this.sprite.getFrame_0());
      }
      return this;
   }
   virtual void nextRotation()
   {
        this.sprite.nextFrame_0();
        this.angleInfo.adjustAngle(this.sprite.getFrame_0());
   }
   virtual void previousRotation()
   {
        this.sprite.prevFrame_0();
        this.angleInfo.adjustAngle(this.sprite.getFrame_0());
   }
   virtual void setFrameByDirection(Direction direction)
   {
        MathAngle angle;
        angle = this.directionUtil.getFrameAngle(direction);
        this.adjustFrameToAngle(angle);
   }
   virtual void setFrameToAngle(MathAngle angle)
   {
        this.adjustFrameToAngle(angle);
   }
   virtual void setFrame(int index)
   {
        this.sprite.setFrame_1_int(index);
        this.angleInfo.adjustAngle(this.getFrame());
   }
   virtual void adjustFrameToAngle(MathAngle angle)
   {
        this.adjustFrame(angle.getValue());
   }
   virtual void adjustFrame(short angle)
   {
      AngleIncrementInfo jtemp2;
        jtemp2 = this.angleInfo.getAngleIncrementInfo();
        this.setFrame(this.frameUtil.getFrameForAngle(angle, ((int) jtemp2.getAngleIncrement())));
   }
};


void AllBinarySpriteRotationAnimation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


