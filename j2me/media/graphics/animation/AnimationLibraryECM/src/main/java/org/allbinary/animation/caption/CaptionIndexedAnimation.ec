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
import "IndexedAnimation"
import "Animation"
import "AllBinaryEventObject"
import "TimeDelayHelper"
import "Player"
import "AnimationBehavior"
import "GameTickTimeDelayHelperFactory"
import "AnimationEventHandler"
import "PrimitiveIntUtil"
import "Graphics"

public class CaptionIndexedAnimation : IndexedAnimation
{
public:
   Animation animationInterface;
   IndexedAnimation movieIndexedAnimationInterface;
   int captionDx;
   int captionDy;
   int dx;
   int dy;
   int time;
   AllBinaryEventObject END_EVENT;
   TimeDelayHelper timeDelayHelper;
   JObject player;
   CaptionIndexedAnimation jinit_CaptionIndexedAnimation_9(Animation animationInterface, IndexedAnimation movieIndexedAnimationInterface, JObject player, int captionDx, int captionDy, int dx, int dy, int time, AnimationBehavior animationBehavior)
   {
      {
        int timePerFrame;
        jinit_IndexedAnimation_1(animationBehavior);
        this.animationInterface = animationInterface;
        this.movieIndexedAnimationInterface = movieIndexedAnimationInterface;
        this.captionDx = captionDx;
        this.captionDy = captionDy;
        this.dx = dx;
        this.dy = dy;
        this.time = time;
        this.END_EVENT = (AllBinaryEventObject { }).jinit_AllBinaryEventObject_1(this);
        timePerFrame = this.time / this.getSize();
        this.timeDelayHelper = (TimeDelayHelper { }).jinit_TimeDelayHelper_1(timePerFrame);
        this.player = player;
        ((void (*)(void *))JR_method(this.player, "start_0"))(this.player);
      }
      return this;
   }
   virtual void nextFrame()
   {
      GameTickTimeDelayHelper jtemp1;
      AnimationEventHandler jtemp2;
        jtemp1 = GameTickTimeDelayHelperFactory_getInstance();
        if (this.timeDelayHelper.isTime(jtemp1.startTime)) {
            this.movieIndexedAnimationInterface.nextFrame();
        }
        if (this.isLastFrame()) {
            jtemp2 = AnimationEventHandler_getInstance();
            jtemp2.fireEvent(this.END_EVENT);
        }
   }
   virtual bool isLastFrame()
   {
        if (this.movieIndexedAnimationInterface.getFrame() == this.getSize() - 1) {
            return true;
        } else {
            return false;
        }
   }
   virtual void previousFrame()
   {
        this.movieIndexedAnimationInterface.previousFrame();
   }
   virtual void setFrame(int index)
   {
        this.movieIndexedAnimationInterface.setFrame(index);
   }
   virtual int getFrame()
   {
        return this.movieIndexedAnimationInterface.getFrame();
   }
   virtual int getSize()
   {
        return this.movieIndexedAnimationInterface.getSize();
   }
   virtual void setSequence(int * sequence)
   {
   }
   virtual int * getSequence()
   {
        return PrimitiveIntUtil_getArrayInstance();
   }
   virtual void paintXY(Graphics graphics, int x, int y)
   {
        this.animationInterface.paintXY(graphics, x + this.captionDx, y + this.captionDy);
        this.movieIndexedAnimationInterface.paintXY(graphics, x + this.captionDx + this.dx, y + this.captionDy + this.dy);
   }
   virtual void paintThreedXYZ(Graphics graphics, int x, int y, int z)
   {
        this.animationInterface.paintThreedXYZ(graphics, x + this.captionDx, y + this.captionDy, z);
        this.movieIndexedAnimationInterface.paintThreedXYZ(graphics, x + this.captionDx + this.dx, y + this.captionDy + this.dy, z);
   }
};


void CaptionIndexedAnimation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


