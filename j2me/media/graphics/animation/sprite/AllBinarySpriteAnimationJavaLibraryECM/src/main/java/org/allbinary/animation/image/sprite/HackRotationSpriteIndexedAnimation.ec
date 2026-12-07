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
import "RotationAnimation"
import "Sprite"
import "Image"
import "CircularIndexUtil"
import "AngleInfo"
import "AnimationBehavior"
import "Graphics"
import "PrimitiveIntUtil"

public class HackRotationSpriteIndexedAnimation : RotationAnimation
{
public:
   Sprite sprite;
   Image image;
   HackRotationSpriteIndexedAnimation jinit_HackRotationSpriteIndexedAnimation_4(Sprite sprite, Image image, AngleInfo angleInfo, AnimationBehavior animationBehavior)
   {
      AngleIncrementInfo jtemp1;
      {
        jtemp1 = angleInfo.getAngleIncrementInfo();
        jinit_RotationAnimation_3(angleInfo, CircularIndexUtil_createInstance(360 / ((int) jtemp1.getAngleIncrement())), animationBehavior);
        this.sprite = sprite;
        this.image = image;
      }
      return this;
   }
   virtual int getAnimationSize()
   {
        return this.getSize();
   }
   virtual void paintFrame(Graphics g, int frame, int x, int y)
   {
        this.setFrame(frame);
        this.paintXY(g, x, y);
   }
   virtual void paintXY(Graphics g, int x, int y)
   {
        this.sprite.setPosition(x, y);
        this.paint(g);
   }
   virtual void paint(Graphics g)
   {
        this.sprite.paint(g);
   }
   virtual void nextRotation()
   {
        this.sprite.nextFrame();
   }
   virtual void previousRotation()
   {
        this.sprite.prevFrame();
   }
   virtual int getSize()
   {
        return this.sprite.getRawFrameCount();
   }
   virtual void setFrame(int frame)
   {
        this.sprite.setFrame(frame);
   }
   virtual int getFrame()
   {
        return this.sprite.getFrame();
   }
   virtual void setSequence(int * sequence)
   {
   }
   virtual int * getSequence()
   {
        return PrimitiveIntUtil_getArrayInstance();
   }
};


void HackRotationSpriteIndexedAnimation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


