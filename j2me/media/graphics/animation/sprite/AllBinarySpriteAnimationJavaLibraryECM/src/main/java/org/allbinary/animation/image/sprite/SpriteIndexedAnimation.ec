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
import "IndexedAnimation"
import "ColorCompositeInterface"
import "Sprite"
import "Image"
import "BasicColor"
import "StringMaker"
import "CommonLabels"
import "AnimationBehavior"
import "BasicColorFactory"
import "Graphics"
import "PrimitiveIntUtil"

public class SpriteIndexedAnimation : IndexedAnimation
{
public:
   Sprite sprite;
   Image image;
   BasicColor * basicColorArray;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ColorCompositeInterface") || !strcmp(jname, "BasicColorCompositeSetterInterface") || IndexedAnimation::jimplements(jname);
   }
   SpriteIndexedAnimation jinit_SpriteIndexedAnimation_4(Sprite sprite, Image image, BasicColor * basicColorArray, AnimationBehavior animationBehavior)
   {
      StringMaker jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
      StringMaker jtemp5;
      CommonLabels jtemp6;
      {
        jinit_IndexedAnimation_1(animationBehavior);
        this.sprite = sprite;
        this.image = image;
        this.basicColorArray = basicColorArray;
        if (JR_len(this.basicColorArray) != 0 && this.getSize() != JR_len(this.basicColorArray)) {
            jtemp6 = CommonLabels_getInstance();
            jtemp5 = (StringMaker { }).jinit_StringMaker_0();
            jtemp4 = jtemp5.append(jtemp6.TOTAL_LABEL);
            jtemp3 = jtemp4.appendint(this.getSize());
            jtemp2 = jtemp3.append(JR_lit("!="));
            jtemp1 = jtemp2.appendint(JR_len(this.basicColorArray));
            JR_throw((Exception { }).jinit_Exception_1(jtemp1.toString()));
        }
      }
      return this;
   }
   virtual int getAnimationSize()
   {
        return this.getSize();
   }
   virtual void setBasicColorP(BasicColor basicColor)
   {
        { int index; for (index = 0; index < JR_len(this.basicColorArray); index++) {
            if (basicColor == this.basicColorArray[JR_index((void *)(this.basicColorArray), index)]) {
                this.setFrame(index);
                break;
            }
        } }
   }
   virtual BasicColor getBasicColorP()
   {
      BasicColorFactory jtemp7;
        if (JR_len(this.basicColorArray) < this.getFrame()) {
            return this.basicColorArray[JR_index((void *)(this.basicColorArray), this.getFrame())];
        } else {
            jtemp7 = BasicColorFactory_getInstance();
            return jtemp7.WHITE;
        }
   }
   virtual void paintFrame(Graphics graphics, int frame, int x, int y)
   {
        this.setFrame(frame);
        this.sprite.setPosition_2_intint(x, y);
        this.sprite.paint_1_Graphics(graphics);
   }
   virtual void paintXY(Graphics graphics, int x, int y)
   {
        this.sprite.setPosition_2_intint(x, y);
        this.sprite.paint_1_Graphics(graphics);
   }
   virtual void paint(Graphics graphics)
   {
        this.sprite.paint_1_Graphics(graphics);
   }
   virtual void nextFrame()
   {
        this.sprite.nextFrame_0();
   }
   virtual void previousFrame()
   {
        this.sprite.prevFrame_0();
   }
   virtual int getSize()
   {
        return this.sprite.getRawFrameCount_0();
   }
   virtual void setFrame(int frame)
   {
        this.sprite.setFrame_1_int(frame);
   }
   virtual int getFrame()
   {
        return this.sprite.getFrame_0();
   }
   virtual bool isLastFrame()
   {
        if (this.sprite.getFrame_0() == this.getSize() - 1) {
            return true;
        } else {
            return false;
        }
   }
   virtual int getLastFrame()
   {
        return this.getSize();
   }
   virtual void setSequence(int * sequence)
   {
   }
   virtual int * getSequence()
   {
        return PrimitiveIntUtil_getArrayInstance();
   }
   virtual void close()
   {
   }
   virtual void finalize()
   {
   }
};


void SpriteIndexedAnimation_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


