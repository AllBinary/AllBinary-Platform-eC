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
// package org.allbinary.animation
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Animation"
import "IndexedAnimationInterface"
import "LogUtil"
import "CommonStrings"
import "AnimationBehavior"
import "PrimitiveIntUtil"

public class IndexedAnimation : Animation
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   AnimationBehavior animationBehaviorP;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "IndexedAnimationInterface") || !strcmp(jname, "SequentialAnimationInterface") || !strcmp(jname, "AnimationInterface") || !strcmp(jname, "SequenceInterface") || !strcmp(jname, "LocationPaintableInterface") || Animation::jimplements(jname);
   }

   void jfields_IndexedAnimation()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   IndexedAnimation jinit_IndexedAnimation_1(AnimationBehavior animationBehavior)
   {
      jinit_Animation_0();
      jfields_IndexedAnimation();
      {
        this.animationBehaviorP = animationBehavior;
      }
      return this;
   }
   virtual AnimationBehavior getAnimationBehavior()
   {
        return this.animationBehaviorP;
   }
   virtual void reset()
   {
        this.animationBehaviorP.reset();
        this.setFrame(0);
   }
   virtual void setFrame(int index)
   {
   }
   virtual int getFrame()
   {
        return 0;
   }
   virtual int getAnimationSize()
   {
        JR_throw((Exception { }).jinit_Exception_1(this.commonStrings.NOT_IMPLEMENTED));
   }
   virtual int getSize()
   {
        return 0;
   }
   virtual void previousFrame()
   {
   }
   virtual bool isLastFrame()
   {
        if (this.getFrame() == this.getSize() - 1) {
            return true;
        } else {
            return false;
        }
   }
   virtual void setSequence(int * sequence)
   {
   }
   virtual int * getSequence()
   {
        return PrimitiveIntUtil_getArrayInstance();
   }
   virtual void setState(IndexedAnimation indexedAnimation)
   {
        this.setFrame(indexedAnimation.getFrame());
        this.setDx(indexedAnimation.getDx());
        this.setDy(indexedAnimation.getDy());
   }
   virtual int getWidth()
   {
        return 0;
   }
   virtual int getHeight()
   {
        return 0;
   }
};


void IndexedAnimation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


