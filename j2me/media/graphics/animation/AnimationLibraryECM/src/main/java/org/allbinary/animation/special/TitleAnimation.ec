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
// package org.allbinary.animation.special
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "SpecialAnimation"
import "ABSystemWrapper"
import "BasicColor"
import "IndexedAnimation"
import "DisplayInfoSingleton"
import "IndexedAnimationBehavior"
import "AnimationBehavior"
import "PrimitiveIntUtil"
import "Graphics"
import "BasicColorFactory"

public class TitleAnimation : SpecialAnimation
{
public:
   ABSystemWrapper systemWrapper;
   float deltaX;
   float deltaY;
   float deltaZ;
   BasicColor * basicColorArray;
   int * dxArray;
   int * dyArray;
   int widthP;
   IndexedAnimation * animationInterfaceArray;
   int sizeP;
   int y;
   int64 lastFrameStartTime;
   DisplayInfoSingleton displayInfoSingleton;
   BasicColor CLEAR_COLOR;

   void jfields_TitleAnimation()
   {
      BasicColorFactory jtemp6;
    this.systemWrapper = ABSystemWrapper_getInstance();
    this.displayInfoSingleton = DisplayInfoSingleton_getInstance();
    jtemp6 = BasicColorFactory_getInstance();
    this.CLEAR_COLOR = jtemp6.CLEAR_COLOR;
   }
   TitleAnimation jinit_TitleAnimation_7(IndexedAnimation * animationInterfaceArray, BasicColor * basicColorArray, int * dxArray, int * dyArray, int y, int width, AnimationBehavior animationBehavior)
   {
      {
        jinit_SpecialAnimation_1(animationBehavior);
        jfields_TitleAnimation();
        this.lastFrameStartTime = this.systemWrapper.currentTimeMillis();
        this.animationInterfaceArray = animationInterfaceArray;
        this.sizeP = JR_len(this.animationInterfaceArray);
        this.basicColorArray = basicColorArray;
        this.dxArray = dxArray;
        this.dyArray = dyArray;
        this.y = y;
        this.widthP = width;
        this.reset();
      }
      return this;
   }
   virtual void nextFrame()
   {
      IndexedAnimation jtemp1;
        int64 currentTime;
        int64 totalTimeElapsed;
        IndexedAnimationBehavior indexedAnimationBehavior;
        currentTime = this.systemWrapper.currentTimeMillis();
        totalTimeElapsed = currentTime - this.lastFrameStartTime;
        indexedAnimationBehavior = ((IndexedAnimationBehavior)(this.getAnimationBehavior()));
        if (totalTimeElapsed > indexedAnimationBehavior.frameDelayTime) {
            this.previousFrame();
            this.lastFrameStartTime = currentTime;
        }
        jtemp1 = this.animationInterfaceArray[JR_index((void *)(this.animationInterfaceArray), 0)];
        if (jtemp1.getFrame() == 0) {
            indexedAnimationBehavior.loopIndex++;
        }
   }
   virtual bool isComplete()
   {
        IndexedAnimationBehavior indexedAnimationBehavior;
        indexedAnimationBehavior = ((IndexedAnimationBehavior)(this.getAnimationBehavior()));
        if (indexedAnimationBehavior.loopTotal == -1 || indexedAnimationBehavior.loopIndex < indexedAnimationBehavior.loopTotal || this.getFrame() != 0) {
            return false;
        } else {
            return true;
        }
   }
   virtual void setSequence(int * sequence)
   {
   }
   virtual int * getSequence()
   {
        return PrimitiveIntUtil_getArrayInstance();
   }
   virtual int getSize()
   {
      IndexedAnimation jtemp2;
        jtemp2 = this.animationInterfaceArray[JR_index((void *)(this.animationInterfaceArray), 0)];
        return jtemp2.getSize();
   }
   virtual int getFrame()
   {
      IndexedAnimation jtemp3;
        jtemp3 = this.animationInterfaceArray[JR_index((void *)(this.animationInterfaceArray), 0)];
        return jtemp3.getFrame();
   }
   virtual void setFrame(int frame)
   {
      IndexedAnimation jtemp4;
        { int index; for (index = 0; index < this.sizeP; index++) {
            jtemp4 = this.animationInterfaceArray[JR_index((void *)(this.animationInterfaceArray), index)];
            jtemp4.setFrame(frame);
        } }
   }
   virtual void setLastFrame()
   {
        this.setFrame(this.getSize() - 1);
   }
   virtual void reset()
   {
        IndexedAnimationBehavior indexedAnimationBehavior;
        this.setLastFrame();
        indexedAnimationBehavior = (((IndexedAnimationBehavior)(this.getAnimationBehavior())));
        indexedAnimationBehavior.reset();
   }
   virtual void previousFrame()
   {
      IndexedAnimation jtemp5;
        { int index; for (index = 0; index < this.sizeP; index++) {
            jtemp5 = this.animationInterfaceArray[JR_index((void *)(this.animationInterfaceArray), index)];
            jtemp5.previousFrame();
        } }
   }
   virtual void paintFrameXY(Graphics graphics, int frame, int x, int y)
   {
        this.setFrame(frame);
        this.paintXY(graphics, x, y);
   }
   virtual void paintXY(Graphics graphics, int ax, int ay)
   {
      IndexedAnimation jtemp7;
        int x;
        int deltaX;
        int deltaY;
        x = 0;
        if (this.widthP != Integer_MIN_VALUE) {
            x = ((this.displayInfoSingleton.getLastWidth() - this.widthP) / 2);
        }
        deltaX = 0;
        deltaY = 0;
        { int index; for (index = 0; index < this.sizeP; index++) {
            deltaX = this.dxArray[JR_index((void *)(this.dxArray), index)] + x;
            deltaY = this.dyArray[JR_index((void *)(this.dyArray), index)] + this.y;
            if (this.basicColorArray[JR_index((void *)(this.basicColorArray), index)] != this.CLEAR_COLOR) {
                this.basicSetColorUtil.setBasicColorP(graphics, this.basicColorArray[JR_index((void *)(this.basicColorArray), index)]);
            }
            jtemp7 = this.animationInterfaceArray[JR_index((void *)(this.animationInterfaceArray), index)];
            jtemp7.paintXY(graphics, deltaX, deltaY);
        } }
   }
};


void TitleAnimation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

TitleAnimation TitleAnimation_createAnimation(IndexedAnimation * animationInterfaceArray, BasicColor * basicColorArray, int * dxArray, int * dyArray, int y, int width)
{
        return (TitleAnimation { }).jinit_TitleAnimation_7((void *)(animationInterfaceArray), (void *)(basicColorArray), (void *)(dxArray), (void *)(dyArray), y, width, (IndexedAnimationBehavior { }).jinit_IndexedAnimationBehavior_2(1, 250));
}


