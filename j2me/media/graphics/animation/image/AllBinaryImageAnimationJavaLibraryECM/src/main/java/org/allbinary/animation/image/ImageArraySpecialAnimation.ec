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
// package org.allbinary.animation.image
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ImageArrayAnimation"
import "SpecialAnimationInterface"
import "TimeDelayHelper"
import "Image"
import "AnimationBehavior"
import "GameTickTimeDelayHelperFactory"
import "DisplayInfoSingleton"
import "Graphics"

public class ImageArraySpecialAnimation : ImageArrayAnimation
{
public:
   TimeDelayHelper timeDelayHelper;
   int loopCount;
   int loopCountTotal;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "SpecialAnimationInterface") || !strcmp(jname, "IndexedAnimationInterface") || !strcmp(jname, "SequentialAnimationInterface") || !strcmp(jname, "AnimationInterface") || !strcmp(jname, "SequenceInterface") || !strcmp(jname, "LocationPaintableInterface") || ImageArrayAnimation::jimplements(jname);
   }

   void jfields_ImageArraySpecialAnimation()
   {
    this.timeDelayHelper = (TimeDelayHelper { }).jinit_TimeDelayHelper_1(270);
    this.loopCount = 0;
    this.loopCountTotal = 1;
   }
   ImageArraySpecialAnimation jinit_ImageArraySpecialAnimation_2(Image * imageArray, AnimationBehavior animationBehavior)
   {
      {
        jinit_ImageArrayAnimation_2((void *)(imageArray), animationBehavior);
        jfields_ImageArraySpecialAnimation();
        this.reset();
      }
      return this;
   }
   virtual int getLoopCount()
   {
        return this.loopCount;
   }
   virtual void setLastFrame()
   {
        this.circularIndexUtil.setIndex(this.circularIndexUtil.getSize() - 1);
   }
   virtual void reset()
   {
        this.setFrame(this.getSize() - 1);
        this.loopCount = 0;
   }
   virtual void nextFrame()
   {
      GameTickTimeDelayHelper jtemp1;
        if (this.getFrame() > 0) {
            jtemp1 = GameTickTimeDelayHelperFactory_getInstance();
            if (this.timeDelayHelper.isTime(jtemp1.startTime)) {
                this.previousFrame();
                if (this.getFrame() == 0) {
                    this.loopCount++;
                }
            }
        }
   }
   virtual bool isComplete()
   {
        if (this.loopCount < this.loopCountTotal || this.getFrame() != 0) {
            return false;
        } else {
            return true;
        }
   }
   virtual void paintXY(Graphics graphics, int x, int y)
   {
      DisplayInfoSingleton jtemp2;
      Image jtemp3;
        jtemp3 = this.getImage(this.circularIndexUtil.getIndex());
        jtemp2 = DisplayInfoSingleton_getInstance();
        x = jtemp2.getLastHalfWidth() - (jtemp3.getWidth_0() >> 1);
        y = 5;
        ImageArrayAnimation::paintXY(graphics, x, y);
   }
};


void ImageArraySpecialAnimation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


